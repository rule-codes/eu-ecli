public import EU
extension EU.ECLI.Number {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case invalidLength(Int)

        case invalidCharacter(String)
    }
}
