extension Sequence {
    public func callAsFunction<A>(language: IETF.BCP.`47`.Tag) -> [A]
    where Element == Translating.Translated<A> {
        self.map { $0(language) }
    }

    public func callAsFunction<A>(with language: IETF.BCP.`47`.Tag) -> [A]
    where Element == Translating.Translated<A> {
        callAsFunction(language: language)
    }

    public func callAsFunction<A>(in language: IETF.BCP.`47`.Tag) -> [A]
    where Element == Translating.Translated<A> {
        callAsFunction(language: language)
    }

    public func callAsFunction<A>(for language: IETF.BCP.`47`.Tag) -> [A]
    where Element == Translating.Translated<A> {
        callAsFunction(language: language)
    }

    public func callAsFunction<A>(_ language: IETF.BCP.`47`.Tag) -> [A]
    where Element == Translating.Translated<A> {
        callAsFunction(language: language)
    }
}
