internal import GRDB

extension AppDatabase {
    /// Stores the drafts as entries.
    ///
    /// A draft whose external ID is already stored for its account updates the date, amount and
    /// summary of that entry instead of adding one.
    public func importEntries(_ drafts: [Entry.Draft]) async throws {
        try await writer.write { db in
            let statement = try db.makeStatement(
                sql: """
                    INSERT INTO entry (id, accountID, externalID, date, amount, summary)
                    VALUES (?, ?, ?, ?, ?, ?)
                    ON CONFLICT (accountID, externalID) DO UPDATE SET
                        date = excluded.date,
                        amount = excluded.amount,
                        summary = excluded.summary
                    """)
            for draft in drafts {
                try statement.execute(arguments: [
                    Entry.ID().description, draft.accountID.description, draft.externalID,
                    draft.date.description, draft.amount, draft.summary,
                ])
            }
        }
    }

    public func setTransfer(_ isTransfer: Bool, for id: Entry.ID) async throws {
        try await writer.write { db in
            try db.execute(
                sql: "UPDATE entry SET isTransfer = ? WHERE id = ?",
                arguments: [isTransfer, id.description])
        }
    }

    /// The entries, newest first.
    public func entries() async throws -> [Entry] {
        try await writer.read { db in
            try Row.fetchAll(db, sql: "SELECT * FROM entry ORDER BY date DESC, id").map { row in
                try Entry(
                    id: row.parse("id"),
                    accountID: row.parse("accountID"),
                    externalID: row.decode(forColumn: "externalID"),
                    date: row.parse("date"),
                    amount: row.decode(forColumn: "amount"),
                    summary: row.decode(forColumn: "summary"),
                    isTransfer: row.decode(forColumn: "isTransfer"))
            }
        }
    }
}
