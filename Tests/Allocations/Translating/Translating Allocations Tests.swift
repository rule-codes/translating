#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_BCP_47
    import ISO_3166
    import ISO_639
    import Testing
    import Translating

    extension Allocations {
        nonisolated(unsafe) static let translating1: IETF.BCP.`47`.Tag = IETF.BCP.`47`.Tag.abkhazian
        nonisolated(unsafe) static let translating2: Swift.Int = 1
        nonisolated(unsafe) static let translating5: Translating.Conjunction = Translating.Conjunction.and
        nonisolated(unsafe) static let translating8: Translating.Text = Translating.Text.empty
        nonisolated(unsafe) static let translating9: Swift.ClosedRange<Swift.Int> = Self.translating2...Self.translating2
        nonisolated(unsafe) static let translating12: Swift.Array<Swift.Int> = [Self.translating2]
        nonisolated(unsafe) static let translating13: (IETF.BCP.`47`.Tag, Swift.Array<Swift.Int>) = (Self.translating1, Self.translating12)

        @Test
        func `Int.days allocates 1`() {
            Self.record("Int.days", expected: 1) { Benchmark.consume(Self.translating2.days) }
        }

        @Test
        func `Int.hours allocates 1`() {
            Self.record("Int.hours", expected: 1) { Benchmark.consume(Self.translating2.hours) }
        }

        @Test
        func `Int.minutes allocates 1`() {
            Self.record("Int.minutes", expected: 1) { Benchmark.consume(Self.translating2.minutes) }
        }

        @Test
        func `Int.months allocates 1`() {
            Self.record("Int.months", expected: 1) { Benchmark.consume(Self.translating2.months) }
        }

        @Test
        func `Int.seconds allocates 1`() {
            Self.record("Int.seconds", expected: 1) { Benchmark.consume(Self.translating2.seconds) }
        }

        @Test
        func `Int.weeks allocates 1`() {
            Self.record("Int.weeks", expected: 1) { Benchmark.consume(Self.translating2.weeks) }
        }

        @Test
        func `Int.years allocates 1`() {
            Self.record("Int.years", expected: 1) { Benchmark.consume(Self.translating2.years) }
        }

        @Test
        func `Translating.Text.any allocates 1`() {
            Self.record("Translating.Text.any", expected: 1) { Benchmark.consume(Self.translating8.any) }
        }

        @Test
        func `Translating.Text.init(_:) of a language allocates 2`() {
            Self.record("Translating.Text.init(_:)", expected: 2) { Benchmark.consume(Translating.Text(Self.translating1)) }
        }

        @Test
        func `Translating.Text.init(_:) of a conjunction allocates 2`() {
            Self.record("Translating.Text.init(_:)", expected: 2) { Benchmark.consume(Translating.Text(Self.translating5)) }
        }

        @Test
        func `Translating.Text.init(_:) of a closed range allocates 68`() {
            Self.record("Translating.Text.init(_:)", expected: 68) { Benchmark.consume((Translating.Text(Self.translating9) as Translating.Text)) }
        }

        @Test
        func `Translating.Text.the allocates 1`() {
            Self.record("Translating.Text.the", expected: 1) { Benchmark.consume(Self.translating8.the) }
        }

        @Test
        func `Translating.Translated.init(dictionaryLiteral:) allocates 4`() {
            Self.record("Translating.Translated.init(dictionaryLiteral:)", expected: 4) { Benchmark.consume(Translating.Translated<Array<Int>>(dictionaryLiteral: Self.translating13)) }
        }
    }
#endif
