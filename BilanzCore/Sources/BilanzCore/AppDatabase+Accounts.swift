internal import GRDB

extension AppDatabase {
    /// Stores the account, updating the stored one that has the same ID.
    public func save(_ account: Account) async throws {
        try await writer.write { db in
            try db.execute(
                sql: """
                    INSERT INTO account (id, institution, name) VALUES (?, ?, ?)
                    ON CONFLICT (id) DO UPDATE SET
                        institution = excluded.institution,
                        name = excluded.name
                    """,
                arguments: [account.id.description, account.institution.rawValue, account.name])
        }
    }

    /// Deletes the account together with its entries and assets.
    public func deleteAccount(_ id: Account.ID) async throws {
        try await writer.write { db in
            try db.execute(sql: "DELETE FROM account WHERE id = ?", arguments: [id.description])
        }
    }

    /// The accounts, ordered by name.
    public func accounts() async throws -> [Account] {
        try await writer.read { db in
            try Row.fetchAll(db, sql: "SELECT * FROM account ORDER BY name, id").map { row in
                try Account(
                    id: row.parse("id"),
                    institution: row.parse("institution"),
                    name: row.decode(forColumn: "name"))
            }
        }
    }
}
