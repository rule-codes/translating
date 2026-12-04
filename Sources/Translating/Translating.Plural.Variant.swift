extension Translating.Plural {
    public enum Variant: String, Codable, Hashable, Sendable {

        case single

        case plural
    }
}

extension Translating.Plural.Variant {
    /// The same form for a `Translating.Plural` of another element type.
    func carried<B>() -> Translating.Plural<B>.Variant {
        switch self {
        case .single: .single
        case .plural: .plural
        }
    }
}
