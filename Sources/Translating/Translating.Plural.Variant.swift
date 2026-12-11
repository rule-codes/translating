extension Translating.Plural {
    @frozen public enum Variant: String, Codable, Hashable, Sendable {

        case single

        case plural
    }
}

extension Translating.Plural.Variant {
    func carried<B>() -> Translating.Plural<B>.Variant {
        switch self {
        case .single: .single
        case .plural: .plural
        }
    }
}
