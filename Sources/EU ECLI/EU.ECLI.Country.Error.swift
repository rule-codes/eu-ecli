public import EU
extension EU.ECLI.Country {

    @frozen public enum Error: Swift::Error, Equatable {

        case invalidLength(Int)

        case invalidCharacter(String)

        case notTheStyleGuideCode(String, styleGuide: String)
    }
}

extension EU.ECLI.Country.Error: Swift.Hashable {}
