public import EU
import ISO_8601

extension EU.ECLI {

    public init(_ text: some StringProtocol) throws(EU.ECLI.Error) {
        let string = String(text)
        let slashed = !string.contains(":") && string.contains("/")
        let parts = string.split(separator: slashed ? "/" : ":", omittingEmptySubsequences: false)
        guard parts.count == 5 else {
            throw .componentCount(parts.count)
        }
        if slashed, string.utf8.contains(where: { (UInt8(ascii: "A")...UInt8(ascii: "Z")).contains($0) }) {
            throw .uppercaseInSlashSyntax(string)
        }
        guard parts[0].uppercased() == "ECLI" else {
            throw .scheme(String(parts[0]))
        }
        let country: EU.ECLI.Country
        do throws(EU.ECLI.Country.Error) {
            country = try EU.ECLI.Country(parts[1])
        } catch {
            throw .country(error)
        }
        let court: EU.ECLI.Court
        do throws(EU.ECLI.Court.Error) {
            court = try EU.ECLI.Court(parts[2])
        } catch {
            throw .court(error)
        }
        let date = try Self.date(parts[3])
        let number: EU.ECLI.Number
        do throws(EU.ECLI.Number.Error) {
            number = try EU.ECLI.Number(parts[4])
        } catch {
            throw .number(error)
        }
        try self.init(country: country, court: court, date: date, number: number)
    }

    private static func date(_ text: Substring) throws(EU.ECLI.Error) -> ISO.`8601`.CalendarDate.Reduced {
        if text.utf8.count == 4, text.utf8.allSatisfy(EU.ECLI.isDigit), let year = Int(text) {
            do throws(ISO.`8601`.CalendarDate.Error) {
                return try ISO.`8601`.CalendarDate.Reduced(year: year)
            } catch {
                throw .date(.invalid(String(text)))
            }
        }
        if let day = ISO.`8601`.CalendarDate(basic: text) {
            return ISO.`8601`.CalendarDate.Reduced(day)
        }
        throw .date(.invalid(String(text)))
    }
}

extension EU.ECLI {

    public var colonSyntax: String {
        ["ECLI", country.code, court.code, dateText, number.code].joined(separator: ":")
    }

    public var slashSyntax: String {
        ["ecli", country.code, court.code, dateText, number.code].joined(separator: "/").lowercased()
    }

    private var dateText: String {
        date.date?.basic ?? date.extended
    }
}

extension EU.ECLI: CustomStringConvertible {

    public var description: String { colonSyntax }
}
