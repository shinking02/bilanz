import BilanzCore
import Testing

@Test func listsAccountsByName() async throws {
    let database = try AppDatabase.inMemory()
    let wallet = try await savedAccount(in: database, institution: .payPay, name: "PayPay")
    let green = try await savedAccount(in: database, institution: .americanExpress, name: "Green")
    let gold = try await savedAccount(in: database, institution: .americanExpress, name: "Gold")

    #expect(try await database.accounts() == [gold, green, wallet])
}

@Test func allowsAccountsThatLookAlike() async throws {
    let database = try AppDatabase.inMemory()
    let first = try await savedAccount(in: database, institution: .americanExpress, name: "Card")
    let second = try await savedAccount(in: database, institution: .americanExpress, name: "Card")

    #expect(Set(try await database.accounts()) == [first, second])
}

@Test func savingAgainRenamesAndKeepsRecords() async throws {
    let database = try AppDatabase.inMemory()
    var account = try await savedAccount(in: database, name: "PayPay")
    try await database.importEntries([try draft(for: account)])

    account.name = "Wallet"
    try await database.save(account)

    #expect(try await database.accounts() == [account])
    #expect(try await database.entries().count == 1)
}

@Test func rejectsAccountWithoutName() async throws {
    let database = try AppDatabase.inMemory()

    await #expect(throws: (any Error).self) {
        try await database.save(Account(institution: .payPay, name: ""))
    }
    #expect(try await database.accounts().isEmpty)
}

@Test func deletingAccountDeletesItsRecords() async throws {
    let database = try AppDatabase.inMemory()
    let kept = try await savedAccount(in: database, name: "Kept")
    let deleted = try await savedAccount(in: database, name: "Deleted")
    try await database.importEntries([try draft(for: kept), try draft(for: deleted)])
    try await database.recordAssets([
        try yen("1000", in: kept, on: "2026-12-30"),
        try yen("2000", in: deleted, on: "2026-12-30"),
    ])

    try await database.deleteAccount(deleted.id)

    #expect(try await database.accounts() == [kept])
    #expect(try await database.entries().map(\.accountID) == [kept.id])
    #expect(try await database.assets().map(\.accountID) == [kept.id])
}
