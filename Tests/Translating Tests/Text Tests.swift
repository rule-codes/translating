import Testing

@testable import Translating

@Suite
struct `Text Tests` {
}

extension `Text Tests` {
    @Suite
    struct `Expressible By Dictionary Literal` {

        @Test
        func `Translating.Text allows empty dictionary literal`() {
            let empty: Translating.Text = .empty

            #expect(empty.default.isEmpty)
            #expect(empty[.english].isEmpty)
            #expect(empty[.dutch].isEmpty)
            #expect(empty[.german].isEmpty)
        }

        @Test
        func `Translating.Text uses English priority`() {
            let translated: Translating.Text = [
                .french: "Bonjour",
                .dutch: "Hallo",
                .english: "Hello",
            ]

            #expect(translated.default == "Hello")
            #expect(translated[.english] == "Hello")
            #expect(translated[.dutch] == "Hallo")
            #expect(translated[.french] == "Bonjour")
        }

        @Test
        func `Translating.Text uses first provided when no English`() {
            let translated: Translating.Text = [
                .spanish: "Hola",
                .dutch: "Hallo",
                .german: "Hallo",
            ]

            #expect(translated.default == "Hola")
            #expect(translated[.spanish] == "Hola")
            #expect(translated[.dutch] == "Hallo")
            #expect(translated[.german] == "Hallo")
        }

        @Test
        func `Single item Translating.Text dictionary literal`() {
            let translated: Translating.Text = [.italian: "Ciao"]

            #expect(translated.default == "Ciao")
            #expect(translated[.italian] == "Ciao")
            #expect(translated[.english] == "Ciao")
        }
    }

    @Suite
    struct `String Literal` {

        @Test
        func `Translating.Text from string literal`() {
            let translated: Translating.Text = "Hello World"

            #expect(translated.default == "Hello World")
            #expect(translated[.english] == "Hello World")
            #expect(translated[.dutch] == "Hello World")
        }

        @Test
        func `Empty string literal`() {
            let translated: Translating.Text = ""

            #expect(translated.default.isEmpty)
            #expect(translated[.english].isEmpty)
            #expect(translated == .empty)
        }

        @Test
        func `Unicode scalar literal`() {
            let translated: Translating.Text = "👋"

            #expect(translated.default == "👋")
            #expect(translated[.english] == "👋")
        }
    }

    @Suite
    struct Punctuation {

        @Test
        func `Static punctuation constants`() {
            #expect(Translating.Text.period[.english] == ".")
            #expect(Translating.Text.comma[.english] == ",")
            #expect(Translating.Text.semicolon[.english] == ";")
            #expect(Translating.Text.questionmark[.english] == "?")
            #expect(Translating.Text.space[.english] == "\u{00a0}")
        }

        @Test
        func `Punctuation works across languages`() {
            let period = Translating.Text.period

            #expect(period[.english] == ".")
            #expect(period[.dutch] == ".")
            #expect(period[.french] == ".")
        }
    }

    @Suite
    struct `Separator Functionality` {

        @Test
        func `And separator initialization`() {
            let separator = Translating.Text(Translating.Conjunction.and)

            #expect(separator[.english] == "and")
            #expect(separator[.dutch] == "en")
            #expect(separator[.french] == "et")
            #expect(separator[.german] == "und")
            #expect(separator[.spanish] == "y")
        }

        @Test
        func `Or separator initialization`() {
            let separator = Translating.Text(Translating.Conjunction.or)

            #expect(separator[.english] == "or")
            #expect(separator[.dutch] == "of")
            #expect(separator[.german] == "oder")
        }

        @Test
        func `And/Or separator initialization`() {
            let separator = Translating.Text(Translating.Conjunction.andOr)

            #expect(separator[.english] == "and/or")
            #expect(separator[.dutch] == "en/of")
            #expect(separator[.german] == "und/oder")
        }
    }

    @Suite
    struct `BCP47.Tag Array` {

        @Test
        func `BCP47.Tag array sorting`() {
            let languages: [IETF.BCP.`47`.Tag] = [.spanish, .english, .dutch, .french]
            let sorted = languages.sort()

            let sortedStrings = sorted.map { "\($0)" }
            let expectedSorted = ["en", "es", "fr", "nl"]

            #expect(sortedStrings == expectedSorted)
        }
    }

    @Suite
    struct `String Array Formatting` {

        @Test
        func `Formatted items with default conjunction`() {
            let items = ["apples", "bananas", "cherries"]
            let formatted = items.punctuated(sign: "and")

            #expect(formatted.count == 3)
            #expect(formatted[0] == "apples;")
            #expect(formatted[1] == "bananas; and")
            #expect(formatted[2] == "cherries.")
        }

        @Test
        func `Formatted items with custom conjunction`() {
            let items = ["red", "blue"]
            let formatted = items.punctuated(sign: "or")

            #expect(formatted.count == 2)
            #expect(formatted[0] == "red; or")
            #expect(formatted[1] == "blue.")
        }

        @Test
        func `Single item formatting`() {
            let items = ["apple"]
            let formatted = items.punctuated(sign: "and")

            #expect(formatted.count == 1)
            #expect(formatted[0] == "apple.")
        }
    }

    @Suite
    struct `Core Functionality` {

        @Test
        func `Map functionality`() {
            let numbers: Translating.Translated<Int> = Translating.Translated(
                default: 5,
                dictionary: [.english: 1, .dutch: 2, .french: 3]
            )

            let strings = numbers.map { "\($0)" }

            #expect(strings.default == "5")
            #expect(strings[.english] == "1")
            #expect(strings[.dutch] == "2")
            #expect(strings[.french] == "3")
        }

        @Test
        func `Call as function syntax`() {
            let greeting: Translating.Text = [
                .english: "Hello",
                .dutch: "Hallo",
            ]

            #expect(greeting(.english) == "Hello")
            #expect(greeting(language: .dutch) == "Hallo")
            #expect(greeting(with: .english) == "Hello")
            #expect(greeting(in: .dutch) == "Hallo")
            #expect(greeting(for: .english) == "Hello")
        }

        @Test
        func `Array call as function syntax`() {
            let greetings: [Translating.Text] = [
                [.english: "Hello", .dutch: "Hallo"],
                [.english: "Goodbye", .dutch: "Dag"],
            ]

            let englishGreetings = greetings(.english)
            let dutchGreetings = greetings(language: .dutch)

            #expect(englishGreetings == ["Hello", "Goodbye"])
            #expect(dutchGreetings == ["Hallo", "Dag"])
        }
    }
}
