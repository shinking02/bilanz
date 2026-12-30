import Foundation

/// What an account holds on a date.
public struct Asset: Hashable, Sendable {
    /// Raw values are stored, so they must never change.
    public enum Kind: String, Sendable {
        case currency = "currency"
        case stock = "stock"
        case fund = "fund"
    }

    public var accountID: Account.ID
    public var date: CalendarDate
    public var kind: Kind
    /// Identifies what is held among its kind, such as `JPY` among currencies.
    public var code: String
    public var name: String
    /// Negative for a liability.
    public var quantity: Decimal
    /// In yen, for one unit.
    public var price: Decimal

    public init(
        accountID: Account.ID, date: CalendarDate, kind: Kind, code: String, name: String,
        quantity: Decimal, price: Decimal
    ) {
        self.accountID = accountID
        self.date = date
        self.kind = kind
        self.code = code
        self.name = name
        self.quantity = quantity
        self.price = price
    }
}
