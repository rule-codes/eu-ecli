public import EU
extension EU.ECLI.Date {

    @frozen public enum Error: Swift::Error, Equatable {

        case invalid(String)

        case monthWithoutDay(String)
    }
}

extension EU.ECLI.Date.Error: Swift.Hashable {}
