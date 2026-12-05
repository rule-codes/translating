#if canImport(Foundation)
    import Testing
    import Translating
    import Translating_Foundation_Integration

    @Suite
    struct `Locale Tests` {}

    extension `Locale Tests` {
        @Suite
        struct `Preferred Language` {

            @Test
            func `BCP47.Tag.preferred returns a valid language`() {
                let preferred = IETF.BCP.`47`.Tag.preferred
                #expect(!String(describing: preferred).isEmpty)
            }

            @Test
            func `BCP47.Tag.preferred is consistent across calls`() {
                #expect(IETF.BCP.`47`.Tag.preferred == IETF.BCP.`47`.Tag.preferred)
            }
        }

        @Suite
        struct `Number In Writing` {

            @Test
            func `Integer spell-out in English`() {
                #expect(42.written(in: .english) == "forty-two")
            }

            @Test
            func `Integer spell-out in Dutch ignores soft hyphens`() {
                #expect(42.written(in: .dutch).replacing("\u{00AD}", with: "") == "tweeënveertig")
            }

            @Test
            func `Integer spell-out in French`() {
                #expect(42.written(in: .french) == "quarante-deux")
            }

            @Test
            func `Zero spell-out`() {
                #expect(0.written(in: .english) == "zero")
            }

            @Test
            func `One hundred spell-out`() {
                #expect(100.written(in: .english) == "one hundred")
            }
        }
    }
#endif
