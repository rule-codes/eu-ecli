public import EU
extension EU.ECLI {

    @frozen public enum Error: Swift::Error, Equatable {

        case componentCount(Int)

        case scheme(String)

        case uppercaseInSlashSyntax(String)

        case country(EU.ECLI.Country.Error)

        case court(EU.ECLI.Court.Error)

        case date(EU.ECLI.Date.Error)

        case number(EU.ECLI.Number.Error)
    }
}

extension EU.ECLI.Error: Swift.Hashable {}
