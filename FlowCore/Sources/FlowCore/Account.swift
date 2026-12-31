/// A place at an institution where money or other assets are held.
public struct Account: Identifiable, Hashable, Sendable {
    public let id: Identifier<Account>
    public let institution: Institution
    public var name: String

    public init(id: Identifier<Account> = Identifier(), institution: Institution, name: String) {
        self.id = id
        self.institution = institution
        self.name = name
    }
}
