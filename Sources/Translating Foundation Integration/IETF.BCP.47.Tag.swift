#if canImport(Foundation)
    public import Foundation
    public import Translating

    extension IETF.BCP.`47`.Tag {

        public static var preferred: Self {
            let identifier = Locale.current.language.languageCode?.identifier ?? "en"
            do {
                return try Self(identifier)
            } catch {
                return .english
            }
        }

        public var locale: Foundation.Locale {
            Foundation.Locale(identifier: String(describing: self))
        }
    }
#endif
