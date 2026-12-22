public import EU
extension EU.ECLI.Court {

    @frozen public enum Error: Swift::Error, Equatable {

        case invalidLength(Int)

        case invalidCharacter(String)

        case startsWithDigit(String)
    }
}

extension EU.ECLI.Court.Error: Swift.Hashable {}
