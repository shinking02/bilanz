import Foundation

/// A unique identifier of a `Subject`.
public struct Identifier<Subject>: Hashable, Sendable {
    private let uuid: UUID

    public init() {
        uuid = UUID()
    }
}

extension Identifier: LosslessStringConvertible {
    public var description: String {
        uuid.uuidString.lowercased()
    }

    public init?(_ description: String) {
        guard let uuid = UUID(uuidString: description) else { return nil }
        self.uuid = uuid
    }
}
