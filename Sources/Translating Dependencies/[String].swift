#if Dependencies
    public import Translating

    extension [String] {

        public func joined(language: IETF.BCP.`47`.Tag, separator: Translating.Conjunction) -> String {
            self.joined(separator: Translating.Text(separator)(language))
        }

        public func joined(separator: Translating.Text) -> Translating.Text {
            .mapping { language in
                self.joined(separator: separator(language))
            }
        }

        public func joined(separator: Translating.Conjunction) -> Translating.Text {
            guard let last = self.last else { return "" }
            guard self.count > 1 else { return .init(last) }

            return .mapping { language in
                let conjunction = Translating.Text(separator)(language)
                let rest = self.dropLast()
                if rest.count == 1 {
                    return "\(rest.joined()) \(conjunction) \(last)"
                }
                return "\(rest.joined(separator: ", ")), \(conjunction) \(last)"
            }
        }

        public func listed(conjunction: Translating.Conjunction? = .and) -> Translating.Translated<Self> {
            let items = self.trimmedOfPunctuation
            let sign = conjunction.map(Translating.Text.init)
            return .mapping { language in
                items.punctuating(sign: sign.map { $0(language) } ?? "")
            }
        }
    }
#endif
