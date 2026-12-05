#if canImport(Foundation)
    public import Foundation
    public import Translating

    extension Translating.Text {

        /// The non-zero components, largest first, in English and Dutch; zero seconds when every component is zero.
        public init(_ dateComponents: DateComponents) {
            let english = Self.duration(dateComponents, in: .english) ?? "0 seconds"
            let dutch = Self.duration(dateComponents, in: .dutch) ?? "0 seconden"
            self.init(default: english, dictionary: [.dutch: dutch, .english: english])
        }

        private static func duration(_ components: DateComponents, in language: IETF.BCP.`47`.Tag) -> String? {
            let units: [(Int?, Translating.Plural<String>)] =
                language == .dutch
                ? [
                    (components.year, .init(single: "jaar", plural: "jaar")),
                    (components.month, .init(single: "maand", plural: "maanden")),
                    (components.weekOfYear, .init(single: "week", plural: "weken")),
                    (components.day, .init(single: "dag", plural: "dagen")),
                    (components.hour, .init(single: "uur", plural: "uur")),
                    (components.minute, .init(single: "minuut", plural: "minuten")),
                    (components.second, .init(single: "seconde", plural: "seconden")),
                ]
                : [
                    (components.year, .init(single: "year", plural: "years")),
                    (components.month, .init(single: "month", plural: "months")),
                    (components.weekOfYear, .init(single: "week", plural: "weeks")),
                    (components.day, .init(single: "day", plural: "days")),
                    (components.hour, .init(single: "hour", plural: "hours")),
                    (components.minute, .init(single: "minute", plural: "minutes")),
                    (components.second, .init(single: "second", plural: "seconds")),
                ]
            let parts = units.compactMap { value, unit -> String? in
                guard let value, value != 0 else { return nil }
                return "\(value) \(value == 1 ? unit.single : unit.plural)"
            }
            return parts.isEmpty ? nil : parts.joined(separator: " ")
        }
    }
#endif
