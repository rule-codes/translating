extension Translating {
    /// The word that joins the last two items of a list.
    public enum Conjunction: Sendable, Hashable, CaseIterable {
        case and
        case or
        case andOr
    }
}

extension Translating.Text {
    public init(_ conjunction: Translating.Conjunction) {
        switch conjunction {
        case .and:
            self = [
                .dutch: "en",
                .english: "and",
                .french: "et",
                .german: "und",
                .spanish: "y",
            ]

        case .or:
            self = [
                .dutch: "of",
                .english: "or",
                .french: "ou",
                .german: "oder",
                .spanish: "o",
            ]

        case .andOr:
            self = [
                .dutch: "en/of",
                .english: "and/or",
                .french: "et/ou",
                .german: "und/oder",
                .spanish: "y/o",
            ]
        }
    }
}
