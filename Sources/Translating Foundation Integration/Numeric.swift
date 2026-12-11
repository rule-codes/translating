#if canImport(Foundation)
    import Foundation
    public import Translating

    extension Numeric {

        public func written(in language: IETF.BCP.`47`.Tag) -> String {
            let formatter = NumberFormatter()
            formatter.numberStyle = .spellOut
            formatter.locale = language.locale
            return formatter.string(for: self) ?? "\(self)"
        }
    }
#endif
