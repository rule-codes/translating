#if Dependencies
    public import Dependencies
    public import Translating

    private enum LanguagesKey: Dependency.Key {}

    extension LanguagesKey {
        static let liveValue: Set<BCP47.Tag> = Translating.languages

        static let testValue: Set<BCP47.Tag> = Translating.languages
    }

    extension Dependency.Values {

        public var languages: Set<BCP47.Tag> {
            get { self[LanguagesKey.self] }
            set { self[LanguagesKey.self] = newValue }
        }
    }
#endif
