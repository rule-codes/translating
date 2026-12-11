extension Translating {
    @dynamicMemberLookup
    @frozen public struct Plural<A> {

        public let single: A

        public let plural: A

        public var preferred: Variant

        public init(
            single: A,
            plural: A,
            preferred: Variant = .single
        ) {
            self.single = single
            self.plural = plural
            self.preferred = preferred
        }
    }
}

extension Translating.Plural {

    public init(
        _ all: A,
        preferred: Variant = .single
    ) {
        self.single = all
        self.plural = all
        self.preferred = preferred
    }

    public init(
        preferred: Variant = .single,
        _ all: (Variant) -> A
    ) {
        self.single = all(.single)
        self.plural = all(.plural)
        self.preferred = preferred
    }
}

extension Translating.Plural {

    public var enkelvoud: A { single }

    public var meervoud: A { plural }

}

extension Translating.Plural {

    public subscript<T>(dynamicMember keyPath: KeyPath<A, T>) -> T {
        switch preferred {
        case .single: return single[keyPath: keyPath]
        case .plural: return plural[keyPath: keyPath]
        }
    }
}

extension Translating.Plural {

    public func callAsFunction(with variant: Variant? = nil) -> A {
        callAsFunction(variant: variant)
    }

    public func callAsFunction(in variant: Variant? = nil) -> A {
        callAsFunction(variant: variant)
    }

    public func callAsFunction(for variant: Variant? = nil) -> A {
        callAsFunction(variant: variant)
    }

    public func callAsFunction(_ variant: Variant? = nil) -> A {
        callAsFunction(variant: variant)
    }

    public func callAsFunction(variant: Variant? = nil) -> A {
        switch variant {
        case .none: return self.preferred == .single ? self.single : self.plural
        case .single: return self.single
        case .plural: return self.plural
        }
    }

}

extension Translating.Plural {

    public func map<B>(_ transform: (A) -> B) -> Translating.Plural<B> {
        return Translating.Plural<B>(
            single: transform(self.single),
            plural: transform(self.plural),
            preferred: self.preferred.carried()
        )
    }

    public func flatMap<B>(_ transform: (A) -> Translating.Plural<B>) -> Translating.Plural<B> {
        return Translating.Plural<B>(
            single: transform(self.single).single,
            plural: transform(self.plural).plural,
            preferred: self.preferred.carried()
        )
    }
}

extension Translating.Plural: Equatable where A: Equatable {}
extension Translating.Plural: Hashable where A: Hashable {}
extension Translating.Plural: Codable where A: Codable {}
extension Translating.Plural: Sendable where A: Sendable {}

extension Translating.Plural<Translating.Text> {
    public static let empty: Self = .init(single: "", plural: "")
}
