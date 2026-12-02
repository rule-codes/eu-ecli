public import EU
extension EU.ECLI {

    public struct Organisation: Sendable, Hashable {

        public let code: String

        internal init(unchecked code: String) {
            self.code = code
        }
    }
}

extension EU.ECLI.Organisation: CustomStringConvertible {

    public var description: String { code }
}
