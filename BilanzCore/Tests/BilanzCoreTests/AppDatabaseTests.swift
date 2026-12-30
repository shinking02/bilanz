import BilanzCore
import Foundation
import Testing

@Test func opensInMemory() throws {
    _ = try AppDatabase.inMemory()
}

@Test func reopensExistingFile() throws {
    let directory = FileManager.default.temporaryDirectory.appending(path: UUID().uuidString)
    try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: directory) }
    let url = directory.appending(path: "bilanz.sqlite")

    _ = try AppDatabase.open(at: url)
    _ = try AppDatabase.open(at: url)
}
