import Foundation

private let fileBackedSecretCleanupFallbackLock = NSLock()

protocol SecretCleanupScheduling {
    func schedule(_ reference: StoredSecretReference) throws
    func cancel(_ reference: StoredSecretReference) throws
}

protocol SecretCleanupProcessing {
    func processPendingCleanup(using secretStore: SecureSecretStoring) throws
}

struct NoopSecretCleanupScheduler: SecretCleanupScheduling {
    func schedule(_ reference: StoredSecretReference) throws {}
    func cancel(_ reference: StoredSecretReference) throws {}
}

struct FileBackedSecretCleanupFallback: SecretCleanupScheduling, SecretCleanupProcessing {
    private let fileURL: URL

    init(fileURL: URL = Self.defaultFileURL()) {
        self.fileURL = fileURL
    }

    func schedule(_ reference: StoredSecretReference) throws {
        try withExclusiveAccess {
            var identifiers = try loadRecoveringFromCorruption()
            identifiers.insert(reference.identifier)
            try save(identifiers)
        }
    }

    func cancel(_ reference: StoredSecretReference) throws {
        try withExclusiveAccess {
            var identifiers = try loadRecoveringFromCorruption()
            identifiers.remove(reference.identifier)
            try save(identifiers)
        }
    }

    func processPendingCleanup(using secretStore: SecureSecretStoring) throws {
        try processPendingCleanup(using: secretStore, protecting: [])
    }

    func processPendingCleanup(
        using secretStore: SecureSecretStoring,
        protecting protectedReferences: Set<StoredSecretReference>
    ) throws {
        let protectedIdentifiers = Set(protectedReferences.map(\.identifier))
        try withExclusiveAccess {
            var identifiers = try loadRecoveringFromCorruption()
            for identifier in identifiers {
                if protectedIdentifiers.contains(identifier) {
                    identifiers.remove(identifier)
                    continue
                }
                do {
                    try secretStore.delete(StoredSecretReference(identifier: identifier))
                    identifiers.remove(identifier)
                } catch SecureSecretStoreError.invalidReference {
                    identifiers.remove(identifier)
                } catch {
                    continue
                }
            }
            try save(identifiers)
        }
    }

    private static func defaultFileURL() -> URL {
        let baseURL = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first
            ?? FileManager.default.temporaryDirectory
        return baseURL
            .appendingPathComponent("AskErnest", isDirectory: true)
            .appendingPathComponent("pending-secret-cleanup.json")
    }

    private func load() throws -> Set<String> {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return []
        }
        let data = try Data(contentsOf: fileURL)
        return Set(try JSONDecoder().decode([String].self, from: data))
    }

    private func loadRecoveringFromCorruption() throws -> Set<String> {
        do {
            return try load()
        } catch DecodingError.dataCorrupted,
                DecodingError.keyNotFound,
                DecodingError.typeMismatch,
                DecodingError.valueNotFound {
            try? quarantineCorruptFile()
            return []
        } catch {
            throw error
        }
    }

    private func save(_ identifiers: Set<String>) throws {
        try FileManager.default.createDirectory(
            at: fileURL.deletingLastPathComponent(),
            withIntermediateDirectories: true
        )
        let data = try JSONEncoder().encode(Array(identifiers).sorted())
        try data.write(to: fileURL, options: .atomic)
    }

    private func quarantineCorruptFile() throws {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return
        }
        let quarantineURL = fileURL
            .deletingLastPathComponent()
            .appendingPathComponent("\(fileURL.lastPathComponent).corrupt-\(UUID().uuidString)")
        try FileManager.default.moveItem(at: fileURL, to: quarantineURL)
    }

    private func withExclusiveAccess(_ work: () throws -> Void) throws {
        fileBackedSecretCleanupFallbackLock.lock()
        defer { fileBackedSecretCleanupFallbackLock.unlock() }
        try work()
    }
}
