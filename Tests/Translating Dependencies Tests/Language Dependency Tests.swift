#if Dependencies
    import Dependencies
    import Dependencies_Test_Support
    import Testing
    @testable import Translating_Dependencies

    @Suite(
        .dependency(\.language, .english)
    )
    struct `Language Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}

    }

    extension `Language Tests` {
        @Suite
        struct `BCP47.Tag Dependency Integration` {

            @Test
            func `BCP47.Tag dependency returns current language`() {
                withDependencies {
                    $0.language = .dutch
                } operation: {
                    @Dependency(\.language) var language
                    #expect(language == .dutch)
                }

                withDependencies {
                    $0.language = .french
                } operation: {
                    @Dependency(\.language) var language
                    #expect(language == .french)
                }
            }

            @Test
            func `BCP47.Tag dependency has correct default values`() {
                #expect(IETF.BCP.`47`.Tag.liveValue == .english)
                #expect(IETF.BCP.`47`.Tag.testValue == .english)
                #expect(IETF.BCP.`47`.Tag.previewValue == .english)
            }

            @Test
            func `Languages dependency provides all languages by default`() {
                withDependencies { _ in

                } operation: {
                    @Dependency(\.languages) var languages
                    #expect(languages.count == Translating.languages.count)
                    #expect(languages.contains(.english))
                    #expect(languages.contains(.dutch))
                    #expect(languages.contains(.french))
                }
            }

            @Test
            func `Languages dependency can be overridden`() {
                let customLanguages: Set<IETF.BCP.`47`.Tag> = [.dutch, .french]

                withDependencies {
                    $0.languages = customLanguages
                } operation: {
                    @Dependency(\.languages) var languages
                    #expect(languages == customLanguages)
                    #expect(languages.count == 2)
                    #expect(languages.contains(.dutch))
                    #expect(languages.contains(.french))
                    #expect(!languages.contains(.german))
                }
            }
        }
    }
#endif
