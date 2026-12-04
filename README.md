# translating

Use this package when you show text, or any other value, in the user's language and want to keep every translation of it in one value. Start from `Translating.Translated<A>`, or `Translating.Text` for text, and read it with a `BCP47.Tag`; the tags have English names such as `.dutch` and `` .`british english` ``. For words with a singular and a plural form, use `Translating.Plural<A>`. Turn on the `Dependencies` trait and import Translating Dependencies when the current language should come from the `language` dependency, as it does for `description`, comparison and the closure initializer. Translating Foundation Integration formats dates, date components and spelled-out numbers with Foundation.

## Laws

- Reading a language returns its own entry if there is one. Otherwise it tries that language's fallback list, such as Afrikaans to Dutch to English, or Basque to Spanish to French to English, and then the default. A language with no list falls back to English and then the default.
- A dictionary literal makes the English entry the default, or the first entry if there is no English. Repeating a language traps. Only a value that is a collection, such as `Translating.Text`, can be written as a dictionary literal; an empty literal gives the empty value. Any other value uses `init(default:dictionary:)` or, with Translating Dependencies, the initializer with a parameter per language.
- A string literal or `Translating.Translated.init(_:)` stores only the default, so every language reads that value.
- Two values are equal when their defaults and stored entries are equal. Values that read the same in every language but are stored differently are not equal.
- `Translating.Translated` encodes as an object with a `default` and a `dictionary` key. Decoding ignores any other key.
- Adding two `Translating.Text` values joins them per language, using each side's own entry or else its default. Fallback lists are not used. Adding a plain string adds it to the default and every entry.
- `map(_:)` transforms the default and every stored entry. `Translating.Plural.map(_:)` and `flatMap(_:)` keep the preferred form.
- `Translating.Text.isEmpty` is true when the default and every stored entry are empty.
- With Translating Dependencies, `description` and `<` read the current `language`, which is English unless overridden. Initializers and formatters that build every language at once use the `languages` set at creation time, which is `Translating.languages` unless overridden. Changing either later doesn't change values already made.
- The initializer with a parameter per language keeps only the languages in `languages` and makes English the default.
- An `Int` count such as `Int.years` is singular only for 1, so 0 is plural. Its words exist in Dutch, English, French, German and Spanish, and other languages fall back.
- A `Translating.Conjunction` reads in Dutch, English, French, German and Spanish. Joining with one puts it between two items; three or more items are joined with commas and a comma before the conjunction.
- `Translating.Text.init(_:)` from date components lists the nonzero units in English and Dutch only, and gives zero seconds when all are zero.
- `BCP47.Tag.locale` uses the tag itself as the locale identifier. `BCP47.Tag.preferred` takes only the system language code and falls back to English. `written(in:)` spells a number out, or gives its digits where the language has no spelled-out form.
