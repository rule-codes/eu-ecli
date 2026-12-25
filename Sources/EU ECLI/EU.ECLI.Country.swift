import ASCII
public import EU
public import ISO_3166_1
import ISO_3166_2

extension EU.ECLI {

    @frozen public enum Country: Hashable {

        case country(ISO.`3166`.`1`.Alpha2)

        case exceptional(ISO.`3166`.`1`.Exceptional)

        case organisation(EU.ECLI.Organisation)
    }
}

extension EU.ECLI.Country {

    public init(_ code: some StringProtocol) throws(EU.ECLI.Country.Error) {
        let text = String(code)
        guard text.utf8.allSatisfy(ASCII.Classification.isLetter) else {
            throw .invalidCharacter(text)
        }
        guard text.utf8.count == 2 else {
            throw .invalidLength(text.utf8.count)
        }
        let upper = text.uppercased()
        if upper == Self.greece {
            self = .country(.gr)
            return
        }
        if upper == "GR" {
            throw .notTheStyleGuideCode(upper, styleGuide: Self.greece)
        }
        do throws(ISO.`3166`.`2`.Territory.Error) {
            switch try ISO.`3166`.`2`.Territory(upper) {
            case .country(let alpha2):
                self = .country(alpha2)

            case .exceptional(let exceptional):
                self = .exceptional(exceptional)

            case .subdivision:
                self = .organisation(EU.ECLI.Organisation(unchecked: upper))
            }
        } catch {
            self = .organisation(EU.ECLI.Organisation(unchecked: upper))
        }
    }

    public var code: String {
        switch self {
        case .country(let alpha2):
            alpha2 == .gr ? Self.greece : alpha2.value.uppercased()

        case .exceptional(let exceptional):
            exceptional.value.uppercased()

        case .organisation(let organisation):
            organisation.code
        }
    }

    public static let europeanUnion = EU.ECLI.Country.exceptional(.eu)

    private static let greece = "EL"
}

extension EU.ECLI.Country: CustomStringConvertible {

    public var description: String { code }
}
