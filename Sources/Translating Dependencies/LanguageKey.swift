#if Dependencies
    public import Dependencies
    public import Translating

    private enum LanguageKey: Dependency.Key {}

    extension LanguageKey {
        static let liveValue: IETF.BCP.`47`.Tag = .english

        static let testValue: IETF.BCP.`47`.Tag = .english

        static let previewValue: IETF.BCP.`47`.Tag = .english
    }

    extension Dependency.Values {

        public var language: IETF.BCP.`47`.Tag {
            get { self[LanguageKey.self] }
            set { self[LanguageKey.self] = newValue }
        }
    }
#endif
