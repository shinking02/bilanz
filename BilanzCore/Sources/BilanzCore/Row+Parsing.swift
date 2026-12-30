internal import GRDB

/// A stored text that cannot be read as the type its column holds.
struct UnreadableText: Error {
    let column: String
    let text: String
}

extension Row {
    func parse<Value: LosslessStringConvertible>(_ column: String) throws -> Value {
        let text = try decode(String.self, forColumn: column)
        guard let value = Value(text) else { throw UnreadableText(column: column, text: text) }
        return value
    }

    func parse<Value: RawRepresentable<String>>(_ column: String) throws -> Value {
        let text = try decode(String.self, forColumn: column)
        guard let value = Value(rawValue: text) else {
            throw UnreadableText(column: column, text: text)
        }
        return value
    }
}
