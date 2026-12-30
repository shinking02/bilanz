import BilanzCore
import Foundation
import Testing

func date(
    _ text: String, sourceLocation: SourceLocation = #_sourceLocation
) throws -> CalendarDate {
    try #require(CalendarDate(text), sourceLocation: sourceLocation)
}

func decimal(_ text: String, sourceLocation: SourceLocation = #_sourceLocation) throws -> Decimal {
    try #require(Decimal(string: text), sourceLocation: sourceLocation)
}

func savedAccount(
    in database: AppDatabase, institution: Institution = .payPay, name: String = "Account"
) async throws -> Account {
    let account = Account(institution: institution, name: name)
    try await database.save(account)
    return account
}

func draft(
    for account: Account, externalID: String = "1", on day: String = "2026-12-30",
    amount: Int = -1200, summary: String = "Store"
) throws -> Entry.Draft {
    Entry.Draft(
        accountID: account.id, externalID: externalID, date: try date(day), amount: amount,
        summary: summary)
}

func yen(_ quantity: String, in account: Account, on day: String) throws -> Asset {
    Asset(
        accountID: account.id, date: try date(day), kind: .currency, code: "JPY", name: "Yen",
        quantity: try decimal(quantity), price: 1)
}

func withTemporaryDirectory<Result>(
    _ body: (URL) async throws -> Result
) async throws -> Result {
    let directory = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString)
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: directory) }
    return try await body(directory)
}
