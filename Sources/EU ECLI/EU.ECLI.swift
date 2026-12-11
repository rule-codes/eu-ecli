public import EU
public import ISO_8601

extension EU {
    @frozen public struct ECLI: Sendable, Hashable {

        public let country: EU.ECLI.Country

        public let court: EU.ECLI.Court

        public let date: ISO.`8601`.CalendarDate.Reduced

        public let number: EU.ECLI.Number

        public init(
            country: EU.ECLI.Country,
            court: EU.ECLI.Court,
            date: ISO.`8601`.CalendarDate.Reduced,
            number: EU.ECLI.Number
        ) throws(EU.ECLI.Error) {
            guard date.precision != .month else {
                throw .date(.monthWithoutDay(date.extended))
            }
            self.country = country
            self.court = court
            self.date = date
            self.number = number
        }
    }
}

extension EU.ECLI {

    public var year: Int { date.year }
}
