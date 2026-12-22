public import EU
extension EU.ECLI.Number {

    @frozen public enum Error: Swift::Error, Equatable {

        case invalidLength(Int)

        case invalidCharacter(String)
    }
}

extension EU.ECLI.Number.Error: Swift.Hashable {}
