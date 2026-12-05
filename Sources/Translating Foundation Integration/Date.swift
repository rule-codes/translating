#if canImport(Foundation)
    public import Foundation
    public import Translating
    #if Dependencies
        import Translating_Dependencies
    #endif

    extension Date {

        public static func placeholder() -> Translating.Text {
            [
                .dutch: "__ ________________ 2021",
                .english: "________________ __, 2021",
            ]
        }
    }

    #if Dependencies
        extension Date {

            /// The date formatted in the current language and in each of the languages.
            public func translated(
                date: FormatStyle.DateStyle,
                time: FormatStyle.TimeStyle
            ) -> Translating.Text {
                Self.text { language in
                    self.formatted(Self.FormatStyle(date: date, time: time, locale: language.locale))
                }
            }

            public func description(
                dateStyle: DateFormatter.Style = .long,
                timeStyle: DateFormatter.Style = .none
            ) -> Translating.Text {
                let formatter = DateFormatter()
                formatter.dateStyle = dateStyle
                formatter.timeStyle = timeStyle
                return Self.text { language in
                    formatter.locale = language.locale
                    return formatter.string(from: self)
                }
            }

            /// The text whose default is `format` in the current language, with an entry for each of the languages.
            static func text(_ format: (IETF.BCP.`47`.Tag) -> String) -> Translating.Text {
                @Dependency(\.language) var current
                @Dependency(\.languages) var languages
                return .init(
                    default: format(current),
                    dictionary: Dictionary(uniqueKeysWithValues: languages.map { ($0, format($0)) })
                )
            }
        }
    #endif
#endif
