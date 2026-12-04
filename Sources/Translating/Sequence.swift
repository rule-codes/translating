extension Sequence {
    public func callAsFunction<A>(language: BCP47.Tag) -> [A]
    where Element == Translating.Translated<A> {
        self.map { $0(language) }
    }

    public func callAsFunction<A>(with language: BCP47.Tag) -> [A]
    where Element == Translating.Translated<A> {
        callAsFunction(language: language)
    }

    public func callAsFunction<A>(in language: BCP47.Tag) -> [A]
    where Element == Translating.Translated<A> {
        callAsFunction(language: language)
    }

    public func callAsFunction<A>(for language: BCP47.Tag) -> [A]
    where Element == Translating.Translated<A> {
        callAsFunction(language: language)
    }

    public func callAsFunction<A>(_ language: BCP47.Tag) -> [A]
    where Element == Translating.Translated<A> {
        callAsFunction(language: language)
    }
}
