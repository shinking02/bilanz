import Foundation
internal import GRDB

/// A SQLite database whose schema is always migrated to the latest version.
public struct AppDatabase: Sendable {
    let writer: any DatabaseWriter

    private init(_ writer: any DatabaseWriter) throws {
        self.writer = writer
        try Schema.migrator.migrate(writer)
    }

    public static func inMemory() throws -> AppDatabase {
        try AppDatabase(DatabaseQueue())
    }

    public static func open(at url: URL) throws -> AppDatabase {
        try AppDatabase(DatabasePool(path: url.path))
    }
}
