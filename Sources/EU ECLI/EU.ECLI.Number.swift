import ASCII
public import EU
extension EU.ECLI {

    @frozen public struct Number: Hashable {

        public let code: String

        public init(_ code: some StringProtocol) throws(EU.ECLI.Number.Error) {
            let text = String(code)
            guard text.utf8.allSatisfy({ ASCII.Classification.isAlphanumeric($0) || $0 == UInt8(ascii: ".") }) else {
                throw .invalidCharacter(text)
            }
            guard (1...25).contains(text.utf8.count) else {
                throw .invalidLength(text.utf8.count)
            }
            self.code = text.uppercased()
        }
    }
}

extension EU.ECLI.Number: CustomStringConvertible {

    public var description: String { code }
}
