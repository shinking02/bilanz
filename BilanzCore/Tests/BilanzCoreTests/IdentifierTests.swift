import BilanzCore
import Testing

@Test func convertsIdentifierToAndFromText() {
    let id = Identifier<Account>()
    #expect(Identifier<Account>(id.description) == id)
    #expect(Identifier<Account>(id.description.uppercased()) == id)
    #expect(Identifier<Account>("not an identifier") == nil)
}

@Test func createsDistinctIdentifiers() {
    #expect(Identifier<Account>() != Identifier<Account>())
}
