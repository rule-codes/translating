#if Dependencies
    public import Translating
    extension [Translating.Text] {
        public func joined(separator: Translating.Conjunction) -> Translating.Text {
            .mapping({ language in
                self.map { $0(language) }.joined(separator: separator)(language)
            })
        }

        public func joined(separator: String) -> Translating.Text {
            .mapping({ language in
                self.map { $0(language) }.joined(separator: separator)
            })
        }
    }
#endif
