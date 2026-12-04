#if canImport(Foundation) && Dependencies
    public import Foundation
    public import Translating
    import Translating_Dependencies

    extension Optional where Wrapped == Date {

        /// The date's description, or a placeholder in its shape when there is no date.
        public func description(
            dateStyle: DateFormatter.Style = .long,
            timeStyle: DateFormatter.Style = .none
        ) -> Translating.Text {
            if let date = self {
                return date.description(dateStyle: dateStyle, timeStyle: timeStyle)
            }
            return Date.text { language in
                switch (dateStyle, timeStyle) {
                case (.none, .none): Date.placeholder()(language)
                case (.none, _): "__:__))"
                default: Date.placeholder()(language)
                }
            }
        }
    }
#endif
