import Foundation
import CryptoKit
import Security

struct SecretValue: Equatable, Sendable, CustomStringConvertible, CustomDebugStringConvertible {
    let rawValue: String

    init(_ rawValue: String) {
        self.rawValue = rawValue
    }

    var description: String {
        rawValue.isEmpty ? "" : "[REDACTED]"
    }

    var debugDescription: String {
        description
    }
}

struct StoredSecretReference: Hashable, Sendable {
    let identifier: String
}

protocol SecureSecretStoring {
    func store(_ secret: SecretValue, for accountID: MailAccountID) throws -> StoredSecretReference
    func retrieve(_ reference: StoredSecretReference) throws -> SecretValue
    func delete(_ reference: StoredSecretReference) throws
}

enum SecureSecretStoreError: Error, Equatable {
    case emptySecret
    case invalidReference
    case wrappingFailed
    case unwrappingFailed
    case unhandledStatus(OSStatus)
}

struct KeychainSecureSecretStore: SecureSecretStoring {
    private let service = "com.askernest.mail-account-secret"
    private let wrappingKeyProvider = LocalSecretWrappingKeyProvider()

    func store(_ secret: SecretValue, for accountID: MailAccountID) throws -> StoredSecretReference {
        guard secret.rawValue.isEmpty == false else {
            throw SecureSecretStoreError.emptySecret
        }

        let data = try wrap(Data(secret.rawValue.utf8))
        let keychainAccount = "\(accountID.rawValue):\(UUID().uuidString)"
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: keychainAccount,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        ]

        let addStatus = SecItemAdd(query as CFDictionary, nil)
        guard addStatus == errSecSuccess else {
            throw SecureSecretStoreError.unhandledStatus(addStatus)
        }

        return StoredSecretReference(identifier: "\(service):\(keychainAccount)")
    }

    func retrieve(_ reference: StoredSecretReference) throws -> SecretValue {
        guard let keychainAccount = keychainAccount(from: reference) else {
            throw SecureSecretStoreError.invalidReference
        }

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: keychainAccount,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess else {
            throw SecureSecretStoreError.unhandledStatus(status)
        }
        guard let data = item as? Data,
              let value = String(data: try unwrap(data), encoding: .utf8) else {
            throw SecureSecretStoreError.unwrappingFailed
        }

        return SecretValue(value)
    }

    func delete(_ reference: StoredSecretReference) throws {
        guard let keychainAccount = keychainAccount(from: reference) else {
            throw SecureSecretStoreError.invalidReference
        }

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: keychainAccount
        ]
        let status = SecItemDelete(query as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw SecureSecretStoreError.unhandledStatus(status)
        }
    }

    private func wrap(_ data: Data) throws -> Data {
        let key = try wrappingKeyProvider.key()
        do {
            guard let combined = try AES.GCM.seal(data, using: key).combined else {
                throw SecureSecretStoreError.wrappingFailed
            }
            return combined
        } catch let error as SecureSecretStoreError {
            throw error
        } catch {
            throw SecureSecretStoreError.wrappingFailed
        }
    }

    private func unwrap(_ data: Data) throws -> Data {
        let key = try wrappingKeyProvider.key()
        let sealedBox: AES.GCM.SealedBox
        do {
            sealedBox = try AES.GCM.SealedBox(combined: data)
            return try AES.GCM.open(sealedBox, using: key)
        } catch {
            throw SecureSecretStoreError.unwrappingFailed
        }
    }

    private func keychainAccount(from reference: StoredSecretReference) -> String? {
        let prefix = "\(service):"
        guard reference.identifier.hasPrefix(prefix),
              reference.identifier.count > prefix.count else {
            return nil
        }
        return String(reference.identifier.dropFirst(prefix.count))
    }
}

private struct LocalSecretWrappingKeyProvider {
    private let service = "com.askernest.local-secret-wrapping-key"
    private let account = "mail-account-secrets"

    func key() throws -> SymmetricKey {
        if let existing = try readKeyData() {
            return SymmetricKey(data: existing)
        }

        var keyData = Data(count: 32)
        let result = keyData.withUnsafeMutableBytes { buffer in
            SecRandomCopyBytes(kSecRandomDefault, buffer.count, buffer.baseAddress!)
        }
        guard result == errSecSuccess else {
            throw SecureSecretStoreError.unhandledStatus(result)
        }

        return SymmetricKey(data: try storeKeyData(keyData))
    }

    private func readKeyData() throws -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        if status == errSecItemNotFound {
            return nil
        }
        guard status == errSecSuccess else {
            throw SecureSecretStoreError.unhandledStatus(status)
        }

        return item as? Data
    }

    private func storeKeyData(_ data: Data) throws -> Data {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        ]
        let status = SecItemAdd(query as CFDictionary, nil)
        if status == errSecSuccess {
            return data
        }
        if status == errSecDuplicateItem, let existing = try readKeyData() {
            return existing
        }
        guard status == errSecSuccess else {
            throw SecureSecretStoreError.unhandledStatus(status)
        }
        return data
    }
}
