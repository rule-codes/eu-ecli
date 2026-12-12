#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import EU_ECLI
    import Testing

    extension Allocations {

        @Test
        func `EU.ECLI init from text`() {
            Self.record("EU.ECLI.init(_:)", expected: 4) {
                do { Benchmark.consume(try EU.ECLI("ECLI:NL:HR:2026:123")) } catch {}
            }
        }

        @Test
        func `EU.ECLI init from parts`() throws {
            let ruling = try EU.ECLI("ECLI:NL:HR:2026:123")
            Self.record("EU.ECLI.init(country:court:date:number:)", expected: 0) {
                do { Benchmark.consume(try EU.ECLI(country: ruling.country, court: ruling.court, date: ruling.date, number: ruling.number)) } catch {}
            }
        }

        @Test
        func `EU.ECLI colonSyntax`() throws {
            let ruling = try EU.ECLI("ECLI:NL:HR:2026:123")
            Self.record("EU.ECLI.colonSyntax", expected: 1) {
                Benchmark.consume(ruling.colonSyntax)
            }
        }

        @Test
        func `EU.ECLI slashSyntax`() throws {
            let ruling = try EU.ECLI("ECLI:NL:HR:2026:123")
            Self.record("EU.ECLI.slashSyntax", expected: 1) {
                Benchmark.consume(ruling.slashSyntax)
            }
        }

        @Test
        func `EU.ECLI description`() throws {
            let ruling = try EU.ECLI("ECLI:NL:HR:2026:123")
            Self.record("EU.ECLI.description", expected: 1) {
                Benchmark.consume(ruling.description)
            }
        }

        @Test
        func `EU.ECLI year`() throws {
            let ruling = try EU.ECLI("ECLI:NL:HR:2026:123")
            Self.record("EU.ECLI.year", expected: 0) {
                Benchmark.consume(ruling.year)
            }
        }

        @Test
        func `EU.ECLI.Country init`() {
            Self.record("EU.ECLI.Country.init(_:)", expected: 0) {
                do { Benchmark.consume(try EU.ECLI.Country("NL")) } catch {}
            }
        }

        @Test
        func `EU.ECLI.Country code`() throws {
            let country = try EU.ECLI("ECLI:NL:HR:2026:123").country
            Self.record("EU.ECLI.Country.code", expected: 0) {
                Benchmark.consume(country.code)
            }
        }

        @Test
        func `EU.ECLI.Country description`() throws {
            let country = try EU.ECLI("ECLI:NL:HR:2026:123").country
            Self.record("EU.ECLI.Country.description", expected: 0) {
                Benchmark.consume(country.description)
            }
        }

        @Test
        func `EU.ECLI.Court init`() {
            Self.record("EU.ECLI.Court.init(_:)", expected: 0) {
                do { Benchmark.consume(try EU.ECLI.Court("HR")) } catch {}
            }
        }

        @Test
        func `EU.ECLI.Number init`() {
            Self.record("EU.ECLI.Number.init(_:)", expected: 0) {
                do { Benchmark.consume(try EU.ECLI.Number("123")) } catch {}
            }
        }

        @Test
        func `EU.ECLI.Number description`() throws {
            let number = try EU.ECLI("ECLI:NL:HR:2026:123").number
            Self.record("EU.ECLI.Number.description", expected: 0) {
                Benchmark.consume(number.description)
            }
        }

        @Test
        func `EU.ECLI.Organisation description`() throws {
            guard case .organisation(let organisation) = try EU.ECLI.Country("XY") else { return }
            Self.record("EU.ECLI.Organisation.description", expected: 0) {
                Benchmark.consume(organisation.description)
            }
        }
    }
#endif
