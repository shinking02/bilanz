import BilanzCore
import Testing

@Test func importsDraftsAsEntries() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)
    let draft = Entry.Draft(
        accountID: account.id, externalID: "A1", date: try date("2026-12-30"), amount: -1200,
        summary: "Convenience store")

    try await database.importEntries([draft])

    let entries = try await database.entries()
    let entry = try #require(entries.first)
    #expect(entries.count == 1)
    #expect(entry.accountID == draft.accountID)
    #expect(entry.externalID == draft.externalID)
    #expect(entry.date == draft.date)
    #expect(entry.amount == draft.amount)
    #expect(entry.summary == draft.summary)
    #expect(!entry.isTransfer)
}

@Test func importingAgainUpdatesOnlyWhatIsReported() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)
    try await database.importEntries([
        try draft(for: account, externalID: "A1", on: "2026-12-29", amount: -1000, summary: "Old")
    ])
    let original = try #require(try await database.entries().first)
    try await database.setTransfer(true, for: original.id)

    try await database.importEntries([
        try draft(for: account, externalID: "A1", on: "2026-12-30", amount: -1200, summary: "New")
    ])

    let entries = try await database.entries()
    let updated = try #require(entries.first)
    #expect(entries.count == 1)
    #expect(updated.id == original.id)
    #expect(updated.isTransfer)
    #expect(updated.date == (try date("2026-12-30")))
    #expect(updated.amount == -1200)
    #expect(updated.summary == "New")
}

@Test func keepsEntriesThatDifferOnlyInExternalID() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)

    try await database.importEntries([
        try draft(for: account, externalID: "A1"), try draft(for: account, externalID: "A2"),
    ])

    #expect(try await database.entries().count == 2)
}

@Test func keepsEntriesOfDifferentAccountsApart() async throws {
    let database = try AppDatabase.inMemory()
    let first = try await savedAccount(in: database)
    let second = try await savedAccount(in: database)

    try await database.importEntries([
        try draft(for: first, externalID: "A1"), try draft(for: second, externalID: "A1"),
    ])

    #expect(Set(try await database.entries().map(\.accountID)) == [first.id, second.id])
}

@Test func importsAllDraftsOrNone() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)
    let unsaved = Account(institution: .payPay, name: "Unsaved")

    await #expect(throws: (any Error).self) {
        try await database.importEntries([try draft(for: account), try draft(for: unsaved)])
    }
    #expect(try await database.entries().isEmpty)
}

@Test func marksAndUnmarksTransfer() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)
    try await database.importEntries([try draft(for: account)])
    let entry = try #require(try await database.entries().first)

    try await database.setTransfer(true, for: entry.id)
    #expect(try await database.entries().map(\.isTransfer) == [true])

    try await database.setTransfer(false, for: entry.id)
    #expect(try await database.entries().map(\.isTransfer) == [false])
}

@Test func listsEntriesNewestFirst() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)

    try await database.importEntries([
        try draft(for: account, externalID: "A1", on: "2026-12-29"),
        try draft(for: account, externalID: "A2", on: "2026-12-31"),
        try draft(for: account, externalID: "A3", on: "2026-12-30"),
    ])

    #expect(try await database.entries().map(\.externalID) == ["A2", "A3", "A1"])
}
