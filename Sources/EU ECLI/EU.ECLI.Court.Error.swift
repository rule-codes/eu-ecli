public import EU
extension EU.ECLI.Court {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case invalidLength(Int)

        case invalidCharacter(String)

        case startsWithDigit(String)
    }
}
