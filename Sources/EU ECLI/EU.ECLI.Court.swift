import ASCII
public import EU
extension EU.ECLI {

    @frozen public struct Court: Hashable {

        public let code: String

        public init(_ code: some StringProtocol) throws(EU.ECLI.Court.Error) {
            let text = String(code)
            guard text.utf8.allSatisfy(ASCII.Classification.isAlphanumeric) else {
                throw .invalidCharacter(text)
            }
            guard (1...7).contains(text.utf8.count) else {
                throw .invalidLength(text.utf8.count)
            }
            guard let first = text.utf8.first, ASCII.Classification.isLetter(first) else {
                throw .startsWithDigit(text)
            }
            self.code = text.uppercased()
        }

        private init(unchecked code: String) {
            self.code = code
        }
    }
}

extension EU.ECLI.Court {

    public static let unlisted = EU.ECLI.Court(unchecked: "XX")

    public var isUnlisted: Bool { self == .unlisted }
}

extension EU.ECLI.Court: CustomStringConvertible {

    public var description: String { code }
}
