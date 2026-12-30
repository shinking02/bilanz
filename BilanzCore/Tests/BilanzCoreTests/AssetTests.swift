import BilanzCore
import Foundation
import Testing

@Test func storesQuantityAndPriceExactly() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)
    let day = try date("2026-12-30")
    let debt = try yen("-53000", in: account, on: "2026-12-30")
    let stock = Asset(
        accountID: account.id, date: day, kind: .stock, code: "7203", name: "Toyota",
        quantity: 100, price: try decimal("3015.5"))
    let fund = Asset(
        accountID: account.id, date: day, kind: .fund, code: "F1", name: "Fund",
        quantity: 1_234_567, price: try decimal("2.5123"))
    let dollars = Asset(
        accountID: account.id, date: day, kind: .currency, code: "USD", name: "US dollar",
        quantity: try decimal("0.1"), price: try decimal("157.2"))

    try await database.recordAssets([debt, stock, fund, dollars])

    #expect(Set(try await database.assets()) == [debt, stock, fund, dollars])
}

@Test func recordingAgainReplacesThatDayOnly() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)
    let other = try await savedAccount(in: database)
    let yesterday = try yen("1000", in: account, on: "2026-12-29")
    let elsewhere = try yen("5000", in: other, on: "2026-12-30")
    let stock = Asset(
        accountID: account.id, date: try date("2026-12-30"), kind: .stock, code: "7203",
        name: "Toyota", quantity: 100, price: 3000)
    try await database.recordAssets([
        yesterday, elsewhere, stock, try yen("2000", in: account, on: "2026-12-30"),
    ])

    let today = try yen("302000", in: account, on: "2026-12-30")
    try await database.recordAssets([today])

    #expect(Set(try await database.assets()) == [yesterday, elsewhere, today])
}

@Test func listsAssetsOldestFirst() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)

    try await database.recordAssets([
        try yen("3", in: account, on: "2026-12-31"),
        try yen("1", in: account, on: "2026-12-29"),
        try yen("2", in: account, on: "2026-12-30"),
    ])

    #expect(try await database.assets().map(\.quantity) == [1, 2, 3])
}

@Test func recordsAllAssetsOrNone() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)
    let recorded = try yen("1000", in: account, on: "2026-12-30")
    try await database.recordAssets([recorded])

    await #expect(throws: (any Error).self) {
        try await database.recordAssets([
            try yen("2000", in: account, on: "2026-12-30"),
            try yen("3000", in: account, on: "2026-12-30"),
        ])
    }
    #expect(try await database.assets() == [recorded])
}

@Test func rejectsQuantityThatIsNotANumber() async throws {
    let database = try AppDatabase.inMemory()
    let account = try await savedAccount(in: database)
    var asset = try yen("1000", in: account, on: "2026-12-30")
    asset.quantity = .nan

    await #expect(throws: (any Error).self) {
        try await database.recordAssets([asset])
    }
}
