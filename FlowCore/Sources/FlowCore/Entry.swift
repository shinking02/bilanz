/// A movement of money recorded on an account.
public struct Entry: Identifiable, Hashable, Sendable {
    public let id: Identifier<Entry>
    public let accountID: Account.ID
    /// Identifies the entry within its account.
    public let externalID: String
    public let date: CalendarDate
    /// In yen, positive when money enters the account.
    public let amount: Int
    public let summary: String
    /// Whether the money only moved between the holder's own accounts, which makes the entry
    /// neither income nor expense.
    public let isTransfer: Bool
}

extension Entry {
    /// What an institution reports about an entry.
    public struct Draft: Hashable, Sendable {
        public var accountID: Account.ID
        public var externalID: String
        public var date: CalendarDate
        public var amount: Int
        public var summary: String

        public init(
            accountID: Account.ID, externalID: String, date: CalendarDate, amount: Int,
            summary: String
        ) {
            self.accountID = accountID
            self.externalID = externalID
            self.date = date
            self.amount = amount
            self.summary = summary
        }
    }
}
