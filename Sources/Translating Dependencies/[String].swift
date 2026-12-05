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

        /// The items joined by commas, the last two by the conjunction in each language.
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

        /// The items as list lines: each ended with `;`, the last with `.`, and the one before last followed by the
        /// conjunction, or by nothing when there is none.
        public func listed(conjunction: Translating.Conjunction? = .and) -> Translating.Translated<Self> {
            .mapping { language in
                self.punctuated(sign: conjunction.map { Translating.Text($0)(language) } ?? "")
            }
        }
    }
#endif
