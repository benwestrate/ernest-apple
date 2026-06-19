import Foundation
import CryptoKit
import Network
import Security

struct IMAPProviderBoundary: Equatable {
    let provider: MailProvider = .imap
}

struct IMAPAccountConnectionService: MailAccountConnectionServicing {
    private let authenticator: IMAPAuthenticating

    init(authenticator: IMAPAuthenticating = NetworkIMAPAuthenticator()) {
        self.authenticator = authenticator
    }

    func connect(_ request: AccountConnectionRequest) throws -> ConnectedMailAccount {
        let emailAddress = request.emailAddress.trimmingCharacters(in: .whitespacesAndNewlines)
        let incomingServer = request.incomingServer.trimmingCharacters(in: .whitespacesAndNewlines)
        let username = request.username.trimmingCharacters(in: .whitespacesAndNewlines)

        guard request.provider == .imap,
              request.port > 0,
              request.port <= 65_535,
              emailAddress.isEmpty == false,
              incomingServer.isEmpty == false,
              request.port != 143 else {
            throw AccountConnectionFailure.invalidServerSettings
        }
        guard username.isEmpty == false, request.password.rawValue.isEmpty == false else {
            throw AccountConnectionFailure.invalidCredentials
        }
        guard Self.isIMAPCommandSafe(username),
              Self.isIMAPCommandSafe(request.password.rawValue) else {
            throw AccountConnectionFailure.invalidCredentials
        }

        do {
            try authenticator.authenticate(
                host: incomingServer,
                port: request.port,
                username: username,
                password: request.password
            )
        } catch IMAPAuthenticationError.invalidCredentials {
            throw AccountConnectionFailure.invalidCredentials
        } catch IMAPAuthenticationError.invalidServerSettings {
            throw AccountConnectionFailure.invalidServerSettings
        } catch IMAPAuthenticationError.networkUnavailable {
            throw AccountConnectionFailure.networkUnavailable
        } catch is CancellationError {
            throw CancellationError()
        } catch {
            throw AccountConnectionFailure.connectionFailed
        }

        return ConnectedMailAccount(
            id: MailAccountID(Self.accountID(emailAddress: emailAddress, incomingServer: incomingServer, port: request.port, username: username)),
            provider: .imap,
            displayName: emailAddress,
            emailAddress: emailAddress,
            providerConfiguration: .imap(
                IMAPMailAccountConfiguration(
                    incomingServer: incomingServer,
                    incomingPort: request.port,
                    username: username
                )
            ),
            secretReference: StoredSecretReference(identifier: "pending")
        )
    }

    private static func accountID(emailAddress: String, incomingServer: String, port: Int, username: String) -> String {
        let accountIdentity = lengthPrefixedIdentity([
            emailAddress.lowercased(),
            incomingServer.lowercased(),
            String(port),
            username
        ])
        let digest = SHA256.hash(data: Data(accountIdentity.utf8))
        let hexDigest = digest.map { String(format: "%02x", $0) }.joined()
        return "imap-\(hexDigest)"
    }

    private static func lengthPrefixedIdentity(_ components: [String]) -> String {
        components
            .map { "\($0.utf8.count):\($0)" }
            .joined(separator: "|")
    }

    private static func isIMAPCommandSafe(_ value: String) -> Bool {
        value.unicodeScalars.allSatisfy { scalar in
            scalar.value >= 0x20 && scalar.value != 0x7F
        }
    }
}

protocol IMAPAuthenticating: Sendable {
    func authenticate(host: String, port: Int, username: String, password: SecretValue) throws
}

enum IMAPAuthenticationError: Error, Equatable {
    case invalidCredentials
    case invalidServerSettings
    case networkUnavailable
    case unexpectedResponse
}

struct IMAPTLSConfiguration: Equatable, Sendable {
    private enum Mode: Equatable, Sendable {
        case systemTrust
        case pinnedCertificate(Data)
    }

    private let mode: Mode

    static let systemTrust = IMAPTLSConfiguration(mode: .systemTrust)

    static func allowPinnedCertificateForLocalHarness(_ certificateDER: Data) -> IMAPTLSConfiguration {
        IMAPTLSConfiguration(mode: .pinnedCertificate(certificateDER))
    }

    fileprivate func makeParameters(verificationQueue: DispatchQueue) -> NWParameters {
        switch mode {
        case .systemTrust:
            return .tls
        case .pinnedCertificate(let certificateDER):
            let options = NWProtocolTLS.Options()
            sec_protocol_options_set_verify_block(
                options.securityProtocolOptions,
                { _, trust, complete in
                    complete(Self.trust(trust, containsPinnedCertificate: certificateDER))
                },
                verificationQueue
            )
            return NWParameters(tls: options)
        }
    }

    private static func trust(_ trust: sec_trust_t, containsPinnedCertificate certificateDER: Data) -> Bool {
        guard let secTrust = sec_trust_copy_ref(trust).takeRetainedValue() as SecTrust?,
              let certificateChain = SecTrustCopyCertificateChain(secTrust) as? [SecCertificate] else {
            return false
        }

        return certificateChain.contains { certificate in
            (SecCertificateCopyData(certificate) as Data) == certificateDER
        }
    }
}

struct NetworkIMAPAuthenticator: IMAPAuthenticating {
    private static let maximumResponseBytes = 65_536
    private let timeout: TimeInterval
    private let tlsConfiguration: IMAPTLSConfiguration

    init(timeout: TimeInterval = 10, tlsConfiguration: IMAPTLSConfiguration = .systemTrust) {
        self.timeout = timeout
        self.tlsConfiguration = tlsConfiguration
    }

    func authenticate(host: String, port: Int, username: String, password: SecretValue) throws {
        guard (1...65_535).contains(port),
              let endpointPort = NWEndpoint.Port(rawValue: UInt16(port)) else {
            throw IMAPAuthenticationError.invalidServerSettings
        }

        guard port != 143 else {
            throw IMAPAuthenticationError.invalidServerSettings
        }
        guard Self.isIMAPCommandSafe(username),
              Self.isIMAPCommandSafe(password.rawValue) else {
            throw IMAPAuthenticationError.invalidCredentials
        }

        let queue = DispatchQueue(label: "com.askernest.imap-authenticator")
        let parameters = tlsConfiguration.makeParameters(verificationQueue: queue)
        let connection = NWConnection(host: NWEndpoint.Host(host), port: endpointPort, using: parameters)
        let ready = DispatchSemaphore(value: 0)
        let completed = DispatchSemaphore(value: 0)
        let box = IMAPAuthenticationBox()

        connection.stateUpdateHandler = { state in
            switch state {
            case .ready:
                ready.signal()
            case .failed(let error):
                box.setConnectionError(error)
                ready.signal()
                completed.signal()
            case .cancelled:
                completed.signal()
            default:
                break
            }
        }

        connection.start(queue: queue)
        try waitForSignal(ready, timeout: timeout, cancelling: connection)
        guard box.connectionError() == nil else {
            connection.cancel()
            throw IMAPAuthenticationError.networkUnavailable
        }

        let tag = "A001"
        let command = "\(tag) LOGIN \(Self.quoted(username)) \(Self.quoted(password.rawValue))\r\n"

        self.receive(on: connection, into: box, untilTag: nil, deadline: Date().addingTimeInterval(timeout)) {
            let greeting = box.receivedText()
            guard Self.isAcceptableGreeting(greeting) else {
                box.setAuthenticationError(IMAPAuthenticationError.invalidServerSettings)
                completed.signal()
                return
            }
            guard Self.isPreauthenticatedGreeting(greeting) == false else {
                box.setAuthenticationError(IMAPAuthenticationError.unexpectedResponse)
                completed.signal()
                return
            }
            box.resetReceivedText()

            let data = Data(command.utf8)
            connection.send(content: data, completion: .contentProcessed { error in
                if let error {
                    box.setAuthenticationError(error)
                    completed.signal()
                    return
                }

                self.receive(on: connection, into: box, untilTag: tag, deadline: Date().addingTimeInterval(timeout)) {
                    completed.signal()
                }
            })
        }

        try waitForSignal(completed, timeout: timeout * 2, cancelling: connection)
        connection.cancel()

        if let authenticationError = box.authenticationError() as? IMAPAuthenticationError {
            throw authenticationError
        }
        if box.connectionError() != nil || box.authenticationError() != nil {
            throw IMAPAuthenticationError.networkUnavailable
        }
        if let status = Self.taggedStatus(in: box.receivedText(), tag: tag) {
            switch status {
            case "OK":
                return
            case "NO", "BAD":
                throw IMAPAuthenticationError.invalidCredentials
            default:
                throw IMAPAuthenticationError.unexpectedResponse
            }
        }

        throw IMAPAuthenticationError.unexpectedResponse
    }

    private func receive(
        on connection: NWConnection,
        into box: IMAPAuthenticationBox,
        untilTag tag: String?,
        deadline: Date,
        completion: @escaping @Sendable () -> Void
    ) {
        connection.receive(minimumIncompleteLength: 1, maximumLength: 4096) { data, _, isComplete, error in
            if let error {
                box.setAuthenticationError(error)
                completion()
                return
            }
            if let data, data.isEmpty == false {
                guard box.receivedByteCount() + data.count <= Self.maximumResponseBytes else {
                    box.setAuthenticationError(IMAPAuthenticationError.unexpectedResponse)
                    completion()
                    return
                }
                box.appendReceivedData(data)
            }
            if Date() >= deadline {
                box.setAuthenticationError(IMAPAuthenticationError.networkUnavailable)
                completion()
                return
            }
            if isComplete {
                completion()
                return
            }
            if let tag, Self.taggedStatus(in: box.receivedText(), tag: tag) != nil {
                completion()
                return
            }
            if tag == nil, box.receivedText().contains("\r\n") {
                completion()
                return
            }
            receive(on: connection, into: box, untilTag: tag, deadline: deadline, completion: completion)
        }
    }

    private func waitForSignal(
        _ semaphore: DispatchSemaphore,
        timeout: TimeInterval,
        cancelling connection: NWConnection
    ) throws {
        let deadline = Date().addingTimeInterval(timeout)
        while Date() < deadline {
            if Task.isCancelled {
                connection.cancel()
                throw CancellationError()
            }
            if semaphore.wait(timeout: .now() + 0.05) == .success {
                return
            }
        }
        connection.cancel()
        throw IMAPAuthenticationError.networkUnavailable
    }

    private static func quoted(_ value: String) -> String {
        "\"\(value.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\""))\""
    }

    private static func isIMAPCommandSafe(_ value: String) -> Bool {
        value.unicodeScalars.allSatisfy { scalar in
            scalar.value >= 0x20 && scalar.value != 0x7F
        }
    }

    private static func isAcceptableGreeting(_ response: String) -> Bool {
        guard let status = firstGreetingStatus(in: response) else {
            return false
        }

        return status == "OK" || status == "PREAUTH"
    }

    private static func isPreauthenticatedGreeting(_ response: String) -> Bool {
        firstGreetingStatus(in: response) == "PREAUTH"
    }

    private static func firstGreetingStatus(in response: String) -> String? {
        guard let firstLine = response
            .components(separatedBy: .newlines)
            .first?
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .uppercased() else {
            return nil
        }
        let parts = firstLine.split(separator: " ", omittingEmptySubsequences: true)
        guard parts.count >= 2, parts[0] == "*" else {
            return nil
        }
        return String(parts[1])
    }

    private static func taggedStatus(in response: String, tag: String) -> String? {
        response
            .components(separatedBy: .newlines)
            .compactMap { line -> String? in
                let trimmedLine = line.trimmingCharacters(in: .whitespacesAndNewlines)
                let prefix = "\(tag) "
                guard trimmedLine.localizedCaseInsensitiveContains(prefix),
                      trimmedLine.range(of: prefix, options: [.caseInsensitive, .anchored]) != nil else {
                    return nil
                }
                return trimmedLine
                    .dropFirst(prefix.count)
                    .split(separator: " ")
                    .first
                    .map { String($0).uppercased() }
            }
            .last
    }
}

private final class IMAPAuthenticationBox: @unchecked Sendable {
    private let lock = NSLock()
    private var connectionErrorValue: Error?
    private var authenticationErrorValue: Error?
    private var receivedDataValue = Data()
    private var receivedTextValue = ""
    private var receivedByteCountValue = 0

    func setConnectionError(_ error: Error) {
        lock.withLock {
            connectionErrorValue = error
        }
    }

    func connectionError() -> Error? {
        lock.withLock {
            connectionErrorValue
        }
    }

    func setAuthenticationError(_ error: Error) {
        lock.withLock {
            authenticationErrorValue = error
        }
    }

    func authenticationError() -> Error? {
        lock.withLock {
            authenticationErrorValue
        }
    }

    func appendReceivedData(_ data: Data) {
        lock.withLock {
            receivedDataValue.append(data)
            receivedTextValue = String(decoding: receivedDataValue, as: UTF8.self)
            receivedByteCountValue += data.count
        }
    }

    func resetReceivedText() {
        lock.withLock {
            receivedDataValue = Data()
            receivedTextValue = ""
            receivedByteCountValue = 0
        }
    }

    func receivedText() -> String {
        lock.withLock {
            receivedTextValue
        }
    }

    func receivedByteCount() -> Int {
        lock.withLock {
            receivedByteCountValue
        }
    }
}
