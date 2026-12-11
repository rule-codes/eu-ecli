public import EU
extension EU.ECLI.Date {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case invalid(String)

        case monthWithoutDay(String)
    }
}
