#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Translating_Dependencies

    extension Allocations {
        nonisolated(unsafe) static let translating1: [Swift.String] = ["a", "b"]

        @Test
        func `[String].listed(conjunction:) allocates 202`() {
            Self.record("[String].listed(conjunction:)", expected: 202) { Benchmark.consume(Self.translating1.listed()) }
        }
    }
#endif
