/// A financial institution that holds accounts.
///
/// Raw values are stored, so they must never change.
public enum Institution: String, Sendable {
    case americanExpress = "americanExpress"
    case payPay = "payPay"
}
