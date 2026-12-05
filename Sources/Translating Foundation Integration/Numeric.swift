#if canImport(Foundation)
    import Foundation
    public import Translating

    extension Numeric {

        /// The number spelled out in words, or in digits where the language has no spelled-out form.
        public func written(in language: IETF.BCP.`47`.Tag) -> String {
            let formatter = NumberFormatter()
            formatter.numberStyle = .spellOut
            formatter.locale = language.locale
            return formatter.string(for: self) ?? "\(self)"
        }
    }
#endif
