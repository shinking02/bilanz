import BilanzCore
import Foundation
import GRDB
import Testing

private let validRows = """
    INSERT INTO account VALUES ('a', 'payPay', 'PayPay');
    INSERT INTO entry VALUES ('e', 'a', 'x', '2026-12-30', -1200, 'Store', 0);
    INSERT INTO asset VALUES ('a', '2026-12-30', 'currency', 'JPY', 'Yen', '-0.5', '1');
    """

/// Runs `body` with a database and a second connection to its file that bypasses the typed API.
private func withRawConnection(
    _ body: (AppDatabase, DatabaseQueue) async throws -> Void
) async throws {
    try await withTemporaryDirectory { directory in
        let url = directory.appending(path: "bilanz.sqlite")
        let database = try AppDatabase.open(at: url)
        try await body(database, DatabaseQueue(path: url.path))
    }
}

@Test func acceptsValidRows() async throws {
    try await withRawConnection { _, connection in
        try await connection.write { db in try db.execute(sql: validRows) }
    }
}

@Test(arguments: [
    "INSERT INTO account VALUES ('b', 'payPay', '')",
    "INSERT INTO account VALUES ('b', 'payPay', NULL)",
    "INSERT INTO entry VALUES ('f', 'missing', 'x', '2026-12-30', 1, '', 0)",
    "INSERT INTO entry VALUES ('f', 'a', 'x', '2026-12-30', 1, '', 0)",
    "INSERT INTO entry VALUES ('f', 'a', 'y', '2026-02-30', 1, '', 0)",
    "INSERT INTO entry VALUES ('f', 'a', 'y', '2026-12-30 12:00', 1, '', 0)",
    "INSERT INTO entry VALUES ('f', 'a', 'y', '2026-12-30', 'one', '', 0)",
    "INSERT INTO entry VALUES ('f', 'a', 'y', '2026-12-30', 1.5, '', 0)",
    "INSERT INTO entry VALUES ('f', 'a', 'y', '2026-12-30', 1, '', 2)",
    "INSERT INTO asset VALUES ('a', '2026-12-30', 'currency', 'JPY', 'Yen', '1', '1')",
    "INSERT INTO asset VALUES ('a', '2026-12-31', 'currency', 'JPY', 'Yen', '1e3', '1')",
    "INSERT INTO asset VALUES ('a', '2026-12-31', 'currency', 'JPY', 'Yen', '1', '1.')",
    "INSERT INTO asset VALUES ('a', '2026-12-31', 'currency', 'JPY', 'Yen', '1', '')",
])
func rejectsRowsThatBreakTheSchema(sql: String) async throws {
    try await withRawConnection { _, connection in
        try await connection.write { db in try db.execute(sql: validRows) }

        await #expect(throws: DatabaseError.self) {
            try await connection.write { db in try db.execute(sql: sql) }
        }
    }
}

@Test func failsToReadInstitutionItDoesNotKnow() async throws {
    try await withRawConnection { database, connection in
        try await connection.write { db in
            try db.execute(sql: "INSERT INTO account VALUES ('a', 'unknown', 'Account')")
        }

        await #expect(throws: (any Error).self) {
            try await database.accounts()
        }
    }
}
