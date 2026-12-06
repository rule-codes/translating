#if Dependencies
    public import Translating
    extension [Translating.Text] {
        /// The texts joined by commas, the last two by the conjunction in each language.
        public func joined(separator: Translating.Conjunction) -> Translating.Text {
            .mapping({ language in
                let conjunction = Translating.Text(separator)(language)
                var result = ""
                for (index, text) in self.enumerated() {
                    if index > 0 {
                        if index != self.indices.last {
                            result += ", "
                        } else if self.count == 2 {
                            result += " \(conjunction) "
                        } else {
                            result += ", \(conjunction) "
                        }
                    }
                    result += text(language)
                }
                return result
            })
        }

        public func joined(separator: String) -> Translating.Text {
            .mapping({ language in
                var result = ""
                for (index, text) in self.enumerated() {
                    if index > 0 { result += separator }
                    result += text(language)
                }
                return result
            })
        }
    }
#endif
