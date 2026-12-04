#if Dependencies
    import Dependencies
    import Foundation
    import Testing
    import Translating
    import Translating_Dependencies

    enum `ReadmeVerification Tests` {}

    extension `ReadmeVerification Tests` {
        @Suite
        struct `Readme Verification` {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
            @Suite struct Integration {}

            @Test
            func `Quick Start example from README lines 38-59`() throws {

                let greeting: Translating.Text = [
                    .english: "Hello",
                    .dutch: "Hallo",
                    .french: "Bonjour",
                ]

                withDependencies {
                    $0.language = .dutch
                } operation: {
                    #expect(greeting.description == "Hallo")
                }

                let englishGreeting = greeting[.english]
                #expect(englishGreeting == "Hello")

                let koreanGreeting = greeting[.korean]
                #expect(koreanGreeting == "Hello")
            }

            @Test
            func `Dictionary literal syntax from README lines 67-74`() {
                let welcome: Translating.Text = [
                    .english: "Welcome",
                    .dutch: "Welkom",
                    .french: "Bienvenue",
                    .spanish: "Bienvenido",
                ]

                #expect(welcome[.english] == "Welcome")
                #expect(welcome[.dutch] == "Welkom")
                #expect(welcome[.french] == "Bienvenue")
                #expect(welcome[.spanish] == "Bienvenido")
            }

            @Test
            func `Parameter-based initialization from README lines 78-85`() {
                let notification = Translating.Text(
                    dutch: "Nieuw bericht",
                    english: "New message",
                    french: "Nouveau message",
                    german: "Neue Nachricht"
                )

                #expect(notification[.english] == "New message")
                #expect(notification[.dutch] == "Nieuw bericht")
                #expect(notification[.french] == "Nouveau message")
                #expect(notification[.german] == "Neue Nachricht")
            }

            @Test
            func `String literal initialization from README lines 89-91`() {
                let message: Translating.Text = "Hello World"

                #expect(message[.english] == "Hello World")
                #expect(message[.dutch] == "Hello World")
            }

            @Test
            func `BCP47.Tag fallback system from README lines 97-106`() {
                let text: Translating.Text = [
                    .english: "Hello",
                    .dutch: "Hallo",
                ]

                #expect(text[.afrikaans] == "Hallo")
                #expect(text[.limburgish] == "Hallo")
                #expect(text[.chinese] == "Hello")
            }

            @Test
            func `Dependency injection from README lines 117-128`() {
                let greeting: Translating.Text = [
                    .english: "Hello",
                    .french: "Bonjour",
                ]

                withDependencies {
                    $0.language = .french
                } operation: {
                    #expect(greeting.description == "Bonjour")
                }
            }

            @Test
            func `Singular/plural forms from README lines 135-144`() {
                let single: Translating.Text = [.english: "item", .dutch: "item"]
                let plural: Translating.Text = [.english: "items", .dutch: "items"]

                let itemLabel = Translating.Plural(
                    single: single,
                    plural: plural
                )

                withDependencies {
                    $0.language = .english
                } operation: {
                    let singleMessage = itemLabel(variant: .single)
                    #expect(singleMessage.description == "item")

                    let pluralMessage = itemLabel(variant: .plural)
                    #expect(pluralMessage.description == "items")
                }
            }

            #if TranslatingPlatform
                @Test
                func `Localized date formatting from README lines 150-160`() {
                    let date = Date()
                    let formatted = date.translated(
                        date: .complete,
                        time: .shortened
                    )

                    withDependencies {
                        $0.language = .english
                    } operation: {
                        #expect(!formatted.description.isEmpty)
                    }

                    withDependencies {
                        $0.language = .dutch
                    } operation: {
                        #expect(!formatted.description.isEmpty)
                    }
                }
            #endif

            @Test
            func `Generic translation container from README lines 166-179`() {
                let prices = Translating.Translated<Double>(dutch: 8.99, english: 9.99, french: 10.99)

                let dutchPrice = prices[.dutch]
                #expect(dutchPrice == 8.99)

                let settings = Translating.Translated<Bool>(dutch: false, english: true)

                #expect(settings[.english] == true)
                #expect(settings[.dutch] == false)
            }

            @Test
            func `String operations from README lines 185-195`() {
                let greeting: Translating.Text = [.english: "hello", .dutch: "hallo"]

                let capitalized = greeting.capitalized
                #expect(capitalized.english == "Hello")
                #expect(capitalized.dutch == "Hallo")

                let withPunctuation = greeting.period
                #expect(withPunctuation.english == "hello.")
                #expect(withPunctuation.dutch == "hallo.")

                let prefix: Translating.Text = [.english: "Good ", .dutch: "Goeie "]
                let time: Translating.Text = [.english: "morning", .dutch: "morgen"]
                let combined = prefix + time

                #expect(combined.english == "Good morning")
                #expect(combined.dutch == "Goeie morgen")
            }

            @Test
            func `Dictionary literal performance recommendation from README lines 238-243`() {

                let text: Translating.Text = [
                    .english: "Hello",
                    .dutch: "Hallo",
                ]

                #expect(text[.english] == "Hello")
                #expect(text[.dutch] == "Hallo")
            }
        }
    }
#endif
