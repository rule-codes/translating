#if Dependencies
    import Dependency
    public import Translating
    extension Translating.Translated: CustomStringConvertible where A == String {

        public var description: String {
            @Dependency(\.language) var language
            return self[language]
        }
    }

    extension Translating.Translated: Comparable where A: Comparable {

        public static func < (lhs: Translating.Translated<A>, rhs: Translating.Translated<A>) -> Bool {
            @Dependency(\.language) var language
            return lhs[language] < rhs[language]
        }
    }
    extension Translating.Translated {

        public init(_ closure: (IETF.BCP.`47`.Tag) -> A) {
            self = .mapping(closure)
        }

        internal static func mapping(
            _ closure: (IETF.BCP.`47`.Tag) -> A
        ) -> Self {
            @Dependency(\.language) var language
            @Dependency(\.languages) var languages

            var dictionary: [IETF.BCP.`47`.Tag: A] = [:]
            dictionary.reserveCapacity(languages.count)
            for tag in languages { dictionary[tag] = closure(tag) }
            return .init(default: closure(language), dictionary: dictionary)
        }
    }
#endif
