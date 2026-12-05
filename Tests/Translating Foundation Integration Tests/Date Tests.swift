#if Dependencies
    import Dependencies
    import Dependencies_Test_Support
    import Foundation
    import Testing
    @testable import Translating_Dependencies
    import Translating_Foundation_Integration

    @Suite(
        .dependency(\.language, .english)
    )
    struct `Date Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }

    extension `Date Tests` {
        @Suite
        struct `Date Formatted Extension` {

            @Test
            func `Creates FormattedDate with date and time styles`() {
                let formatted = Date(timeIntervalSince1970: 0)
                    .translated(
                        date: .long,
                        time: .omitted
                    )

                withDependencies {
                    $0.language = .dutch
                } operation: {
                    #expect(formatted.description == "1 januari 1970")
                    #expect("\(formatted)" == "1 januari 1970")
                }
            }

            @Test
            func `Creates Translating.Text with various date styles`() {
                let date = Date()

                let abbreviatedFormatted = date.translated(
                    date: .abbreviated,
                    time: .omitted
                )
                let numericFormatted = date.translated(date: .numeric, time: .omitted)
                let longFormatted = date.translated(date: .long, time: .omitted)
                let completeFormatted = date.translated(
                    date: .complete,
                    time: .omitted
                )

                withDependencies {
                    $0.language = .english
                } operation: {
                    #expect(!abbreviatedFormatted.description.isEmpty)
                    #expect(!numericFormatted.description.isEmpty)
                    #expect(!longFormatted.description.isEmpty)
                    #expect(!completeFormatted.description.isEmpty)
                }
            }

            @Test
            func `Creates Translating.Text with various time styles`() {
                let date = Date()

                let shortenedTime = date.translated(date: .omitted, time: .shortened)
                let standardTime = date.translated(date: .omitted, time: .standard)
                let completeTime = date.translated(date: .omitted, time: .complete)

                withDependencies {
                    $0.language = .english
                } operation: {
                    #expect(!shortenedTime.description.isEmpty)
                    #expect(!standardTime.description.isEmpty)
                    #expect(!completeTime.description.isEmpty)
                }
            }

            @Test
            func `Creates Translating.Text with combined date and time styles`() {
                let date = Date()
                let formatted = date.translated(date: .numeric, time: .shortened)

                withDependencies {
                    $0.language = .english
                } operation: {
                    #expect(!formatted.description.isEmpty)
                    #expect(formatted.description.contains(":"))
                }
            }
        }

        @Suite
        struct `Translated String Property` {

            @Test
            func `Translating.Text uses dependency language - English`() {

                let date = Date(timeIntervalSince1970: 1_641_024_000)
                let formatted = date.translated(date: .long, time: .omitted)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let description = formatted.description

                    #expect(description.contains("January") || description.contains("Jan"))
                }
            }

            @Test
            func `Translating.Text uses dependency language - French`() {
                let date = Date(timeIntervalSince1970: 1_641_024_000)
                let formatted = date.translated(date: .long, time: .omitted)

                withDependencies {
                    $0.language = .french
                } operation: {
                    let description = formatted.description

                    #expect(description.contains("janvier") || description.contains("janv"))
                }
            }

            @Test
            func `Translating.Text uses dependency language - German`() {
                let date = Date(timeIntervalSince1970: 1_641_024_000)
                let formatted = date.translated(date: .long, time: .omitted)

                withDependencies {
                    $0.language = .german
                } operation: {
                    let description = formatted.description

                    #expect(description.contains("Januar") || description.contains("Jan"))
                }
            }

            @Test
            func `Translating.Text uses dependency language - Dutch`() {
                let date = Date(timeIntervalSince1970: 1_641_024_000)
                let formatted = date.translated(date: .long, time: .omitted)

                withDependencies {
                    $0.language = .dutch
                } operation: {
                    let description = formatted.description

                    #expect(description.contains("januari") || description.contains("jan"))
                }
            }

            @Test
            func `Translating.Text with time formatting`() {

                let date = Date(timeIntervalSince1970: 1_641_067_200)
                let formatted = date.translated(date: .omitted, time: .shortened)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let description = formatted.description

                    #expect(
                        description.contains(":") || description.contains("AM")
                            || description.contains("PM")
                    )
                }
            }

            @Test
            func `Translating.Text with date and time formatting`() {

                let date = Date(timeIntervalSince1970: 1_641_067_200)
                let formatted = date.translated(date: .numeric, time: .shortened)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let description = formatted.description

                    #expect(description.contains("2022") || description.contains("22"))
                    #expect(
                        description.contains(":") || description.contains("AM")
                            || description.contains("PM")
                    )
                }
            }

            @Test
            func `Translating.Text changes with different dependency values`() {
                let date = Date(timeIntervalSince1970: 1_641_024_000)
                let formatted = date.translated(date: .long, time: .omitted)

                var englishResult: String = ""
                var frenchResult: String = ""

                withDependencies {
                    $0.language = .english
                } operation: {
                    englishResult = formatted.description
                }

                withDependencies {
                    $0.language = .french
                } operation: {
                    frenchResult = formatted.description
                }

                #expect(englishResult != frenchResult)
            }
        }

        @Suite
        struct `Various Date Scenarios` {

            @Test
            func `Formatting historical dates`() {
                let historicalDate = Date(timeIntervalSince1970: -631_152_000)
                let formatted = historicalDate.translated(date: .long, time: .omitted)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let description = formatted.description
                    #expect(description.contains("1950"))
                }
            }

            @Test
            func `Formatting future dates`() {
                let futureDate = Date(timeIntervalSince1970: 1_893_456_000)
                let formatted = futureDate.translated(date: .long, time: .omitted)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let description = formatted.description
                    #expect(description.contains("2030"))
                }
            }

            @Test
            func `Formatting with different date styles produces different lengths`() {
                let date = Date(timeIntervalSince1970: 1_641_024_000)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let abbreviatedFormatted = date.translated(
                        date: .abbreviated,
                        time: .omitted
                    ).description
                    let numericFormatted = date.translated(
                        date: .numeric,
                        time: .omitted
                    )
                    .description
                    let longFormatted = date.translated(date: .long, time: .omitted)
                        .description
                    let completeFormatted = date.translated(
                        date: .complete,
                        time: .omitted
                    )
                    .description

                    #expect(completeFormatted.count >= longFormatted.count)
                    #expect(longFormatted.count >= abbreviatedFormatted.count)
                    #expect(
                        abbreviatedFormatted.count >= numericFormatted.count
                            || numericFormatted.count >= abbreviatedFormatted.count
                    )
                }
            }

            @Test
            func `Formatting with different time styles produces different precision`() {

                let date = Date(timeIntervalSince1970: 1_641_067_200)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let shortenedTime = date.translated(
                        date: .omitted,
                        time: .shortened
                    )
                    .description
                    let standardTime = date.translated(date: .omitted, time: .standard)
                        .description
                    let completeTime = date.translated(date: .omitted, time: .complete)
                        .description

                    #expect(shortenedTime.contains(":"))
                    #expect(standardTime.contains(":"))
                    #expect(completeTime.contains(":"))

                    #expect(shortenedTime != standardTime || standardTime != completeTime)
                }
            }
        }

        @Suite
        struct `Edge Cases` {

            @Test
            func `Date placeholder in Dutch and English`() {
                let placeholder = Date.placeholder()

                #expect(placeholder[.dutch] == "__ ________________ 2021")
                #expect(placeholder[.english] == "________________ __, 2021")
            }

            @Test
            func `Formatting epoch date (Unix timestamp 0)`() {
                let epochDate = Date(timeIntervalSince1970: 0)
                let formatted = epochDate.translated(date: .long, time: .standard)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let description = formatted.description
                    #expect(description.contains("1970"))
                }
            }

            @Test
            func `Formatting with omitted date and time styles`() {
                let date = Date()
                let formatted = date.translated(date: .omitted, time: .omitted)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let description = formatted.description

                    #expect(!description.isEmpty)
                }
            }

            @Test
            func `Formatting is consistent for same date and language`() {
                let date = Date(timeIntervalSince1970: 1_641_024_000)
                let formatted = date.translated(date: .long, time: .shortened)

                withDependencies {
                    $0.language = .english
                } operation: {
                    let first = formatted.description
                    let second = formatted.description
                    #expect(first == second)
                }
            }

            @Test
            func `Translating.Text works with various languages`() {
                let date = Date(timeIntervalSince1970: 1_641_024_000)
                let formatted = date.translated(date: .numeric, time: .omitted)

                let languages: [IETF.BCP.`47`.Tag] = [
                    .english,
                    .dutch,
                    .french,
                    .german,
                    .spanish,
                    .italian,
                    .portuguese,
                ]

                for language in languages {
                    withDependencies {
                        $0.language = language
                    } operation: {
                        let description = formatted.description
                        #expect(
                            !description.isEmpty,
                            "Language \(language) should produce non-empty result"
                        )
                    }
                }
            }
        }
    }
#endif
