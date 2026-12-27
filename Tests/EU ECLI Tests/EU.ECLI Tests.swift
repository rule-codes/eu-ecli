import EU_ECLI
import ISO_3166_1
import ISO_8601_1
import Testing

enum `EU.ECLI Tests` {}

extension `EU.ECLI Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `EU.ECLI Tests`.Test.Unit {

    @Test
    func `a Dutch Supreme Court ruling reads its five components`() throws {
        let ruling = try EU.ECLI("ECLI:NL:HR:2026:123")
        #expect(ruling.country == .country(.nl))
        #expect(ruling.court.code == "HR")
        #expect(ruling.year == 2026)
        #expect(ruling.date.precision == .year)
        #expect(ruling.number.code == "123")
    }

    @Test(arguments: [
        "ECLI:NL:HR:2026:123",
        "ECLI:EU:C:2019:1145",
        "ECLI:DE:BVERFG:2020:RS20200505.2BVR085915",
        "ECLI:EL:COS:2015:0402A1",
        "ECLI:CE:ECHR:2016:0426JUD001051110",
        "ECLI:EP:BA:2002:D000300.20020503",
        "ECLI:BE:CASS:2014:ARR.20140204.1",
        "ECLI:NL:XX:2026:1",
    ])
    func `the colon syntax prints as it was read`(text: String) throws {
        #expect(try EU.ECLI(text).description == text)
    }

    @Test
    func `the slash syntax is the same identifier in lowercase`() throws {
        let ruling = try EU.ECLI("ecli/nl/hr/2026/123")
        #expect(ruling == (try EU.ECLI("ECLI:NL:HR:2026:123")))
        #expect(ruling.slashSyntax == "ecli/nl/hr/2026/123")
        #expect(try EU.ECLI("ECLI:EU:C:2019:1145").slashSyntax == "ecli/eu/c/2019/1145")
    }

    @Test
    func `the slash syntax lowers each letter and leaves digits and dots as they are`() throws {
        let ruling = try EU.ECLI("ECLI:NL:AZ09:2026:ABCXYZ.0189")
        #expect(ruling.slashSyntax == "ecli/nl/az09/2026/abcxyz.0189")
    }

    @Test(arguments: ["0000", "9999"])
    func `each year of four digits is a date`(year: String) throws {
        #expect(try EU.ECLI("ECLI:NL:HR:\(year):1").description == "ECLI:NL:HR:\(year):1")
    }

    @Test
    func `capitalisation makes no difference in meaning and prints in capitals`() throws {
        let ruling = try EU.ECLI("ecli:nl:hr:2026:12a")
        #expect(ruling == (try EU.ECLI("ECLI:NL:HR:2026:12A")))
        #expect(ruling.description == "ECLI:NL:HR:2026:12A")
    }

    @Test
    func `the fourth component may be the exact date of the decision`() throws {
        let ruling = try EU.ECLI("ECLI:NL:HR:20260310:123")
        #expect(ruling.date.precision == .day)
        #expect(ruling.date.date == (try ISO.`8601`.`1`.CalendarDate(year: 2026, month: 3, day: 10)))
        #expect(ruling.year == 2026)
        #expect(ruling.description == "ECLI:NL:HR:20260310:123")
        #expect(ruling != (try EU.ECLI("ECLI:NL:HR:2026:123")))
    }

    @Test
    func `the country is the style guide code, ISO 3166 otherwise, EU for the Union and an organisation code`() throws {
        #expect(try EU.ECLI("ECLI:EL:COS:2015:1").country == .country(.gr))
        #expect(try EU.ECLI("ECLI:EU:C:2019:1145").country == .europeanUnion)
        #expect(try EU.ECLI("ECLI:UK:SC:2019:1").country == .exceptional(.uk))
        #expect(try EU.ECLI("ECLI:CH:BGER:2019:1").country == .country(.ch))
        #expect(try EU.ECLI("ECLI:CE:ECHR:2016:1").country.code == "CE")
        #expect(EU.ECLI.Country.country(.gr).code == "EL")
    }

    @Test
    func `XX is the court code reserved for unlisted courts`() throws {
        #expect(try EU.ECLI("ECLI:NL:XX:2026:1").court.isUnlisted)
        #expect(try EU.ECLI("ECLI:NL:HR:2026:1").court.isUnlisted == false)
    }

    @Test
    func `each component prints as its code`() throws {
        let ruling = try EU.ECLI("ecli:el:cos:2015:0402a1")
        #expect("\(ruling.country) \(ruling.court) \(ruling.number)" == "EL COS 0402A1")
        guard case .organisation(let organisation) = try EU.ECLI.Country("ce") else {
            Issue.record("CE is an organisation")
            return
        }
        #expect("\(organisation)" == "CE")
    }

    @Test
    func `an EU.ECLI is built from its components`() throws {
        let ruling = try EU.ECLI(
            country: .country(.nl),
            court: EU.ECLI.Court("RBAMS"),
            date: ISO.`8601`.`1`.CalendarDate.Reduced(year: 2026),
            number: EU.ECLI.Number("1234")
        )
        #expect(ruling.description == "ECLI:NL:RBAMS:2026:1234")
    }
}

extension `EU.ECLI Tests`.Test.`Edge Case` {

    @Test
    func `an EU.ECLI has exactly five components`() {
        #expect(throws: EU.ECLI.Error.componentCount(4)) { try EU.ECLI("ECLI:NL:HR:2026") }
        #expect(throws: EU.ECLI.Error.componentCount(6)) { try EU.ECLI("ECLI:NL:HR:2026:123:4") }
        #expect(throws: EU.ECLI.Error.componentCount(1)) { try EU.ECLI("") }
    }

    @Test
    func `the first component is EU.ECLI`() {
        #expect(throws: EU.ECLI.Error.scheme("ELI")) { try EU.ECLI("ELI:NL:HR:2026:123") }
    }

    @Test
    func `the slash syntax is written in lowercase`() {
        #expect(throws: EU.ECLI.Error.uppercaseInSlashSyntax("ecli/NL/hr/2026/123")) {
            try EU.ECLI("ecli/NL/hr/2026/123")
        }
    }

    @Test
    func `the country code is two Latin letters, and Greece is EL`() {
        #expect(throws: EU.ECLI.Error.country(.invalidLength(3))) { try EU.ECLI("ECLI:NLD:HR:2026:1") }
        #expect(throws: EU.ECLI.Error.country(.invalidCharacter("N1"))) { try EU.ECLI("ECLI:N1:HR:2026:1") }
        #expect(throws: EU.ECLI.Error.country(.notTheStyleGuideCode("GR", styleGuide: "EL"))) {
            try EU.ECLI("ECLI:GR:COS:2015:1")
        }
    }

    @Test
    func `the court code has one to seven Latin alphanumerics and starts with a letter`() {
        #expect(throws: EU.ECLI.Error.court(.invalidLength(0))) { try EU.ECLI("ECLI:NL::2026:1") }
        #expect(throws: EU.ECLI.Error.court(.invalidLength(8))) { try EU.ECLI("ECLI:NL:ABCDEFGH:2026:1") }
        #expect(throws: EU.ECLI.Error.court(.startsWithDigit("1HR"))) { try EU.ECLI("ECLI:NL:1HR:2026:1") }
        #expect(throws: EU.ECLI.Error.court(.invalidCharacter("H-R"))) { try EU.ECLI("ECLI:NL:H-R:2026:1") }
        #expect(throws: EU.ECLI.Error.court(.invalidCharacter("HÖ"))) { try EU.ECLI("ECLI:NL:HÖ:2026:1") }
    }

    @Test
    func `the date is four digits or a real yyyymmdd date`() {
        #expect(throws: EU.ECLI.Error.date(.invalid("26"))) { try EU.ECLI("ECLI:NL:HR:26:1") }
        #expect(throws: EU.ECLI.Error.date(.invalid("20260230"))) { try EU.ECLI("ECLI:NL:HR:20260230:1") }
        #expect(throws: EU.ECLI.Error.date(.invalid("2026-03-10"))) { try EU.ECLI("ECLI:NL:HR:2026-03-10:1") }
        #expect(throws: EU.ECLI.Error.date(.invalid("+026"))) { try EU.ECLI("ECLI:NL:HR:+026:1") }
    }

    @Test
    func `a month without a day is not an EU.ECLI date`() throws {
        #expect(throws: EU.ECLI.Error.date(.monthWithoutDay("2026-03"))) {
            try EU.ECLI(
                country: .country(.nl),
                court: EU.ECLI.Court("HR"),
                date: ISO.`8601`.`1`.CalendarDate.Reduced(year: 2026, month: 3),
                number: EU.ECLI.Number("1")
            )
        }
    }

    @Test
    func `the number has at most 25 Latin alphanumerics or dots and no other punctuation`() {
        #expect(throws: EU.ECLI.Error.number(.invalidLength(0))) { try EU.ECLI("ECLI:NL:HR:2026:") }
        #expect(throws: EU.ECLI.Error.number(.invalidLength(26))) {
            try EU.ECLI("ECLI:NL:HR:2026:12345678901234567890123456")
        }
        #expect(throws: EU.ECLI.Error.number(.invalidCharacter("12-3"))) { try EU.ECLI("ECLI:NL:HR:2026:12-3") }
        #expect(throws: EU.ECLI.Error.number(.invalidCharacter("123 "))) { try EU.ECLI("ECLI:NL:HR:2026:123 ") }
    }

    @Test
    func `EU.ECLI-XL extensions are not part of an EU.ECLI`() {
        #expect(throws: EU.ECLI.Error.componentCount(6)) { try EU.ECLI("ECLI:NL:HR:2026:123(:NLD)") }
        #expect(throws: EU.ECLI.Error.number(.invalidCharacter("123#para1"))) { try EU.ECLI("ECLI:NL:HR:2026:123#para1") }
    }
}
