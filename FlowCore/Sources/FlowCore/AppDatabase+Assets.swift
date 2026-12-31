import Foundation
internal import GRDB

extension AppDatabase {
    /// Stores the assets, replacing everything stored for the same accounts and dates.
    public func recordAssets(_ assets: [Asset]) async throws {
        try await writer.write { db in
            let delete = try db.makeStatement(
                sql: "DELETE FROM asset WHERE accountID = ? AND date = ?")
            for asset in assets {
                try delete.execute(arguments: [
                    asset.accountID.description, asset.date.description,
                ])
            }

            let insert = try db.makeStatement(
                sql: """
                    INSERT INTO asset (accountID, date, kind, code, name, quantity, price)
                    VALUES (?, ?, ?, ?, ?, ?, ?)
                    """)
            for asset in assets {
                try insert.execute(arguments: [
                    asset.accountID.description, asset.date.description, asset.kind.rawValue,
                    asset.code, asset.name, asset.quantity, asset.price,
                ])
            }
        }
    }

    /// The assets, oldest first.
    public func assets() async throws -> [Asset] {
        try await writer.read { db in
            let sql = "SELECT * FROM asset ORDER BY date, accountID, kind, code"
            return try Row.fetchAll(db, sql: sql).map { row in
                try Asset(
                    accountID: row.parse("accountID"),
                    date: row.parse("date"),
                    kind: row.parse("kind"),
                    code: row.decode(forColumn: "code"),
                    name: row.decode(forColumn: "name"),
                    quantity: row.decode(forColumn: "quantity"),
                    price: row.decode(forColumn: "price"))
            }
        }
    }
}
