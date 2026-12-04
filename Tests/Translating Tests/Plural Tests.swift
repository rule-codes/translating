import Testing

@testable import Translating

@Suite
struct `Plural Tests` {

    @Test
    func `Map keeps the preferred form`() {
        let counts = Translating.Plural(single: 1, plural: 2, preferred: .plural)

        let mapped = counts.map { "\($0)" }

        #expect(mapped.preferred == .plural)
        #expect(mapped(nil) == "2")
    }

    @Test
    func `FlatMap keeps the preferred form`() {
        let counts = Translating.Plural(single: 1, plural: 2, preferred: .plural)

        let mapped = counts.flatMap { Translating.Plural("\($0)") }

        #expect(mapped.preferred == .plural)
        #expect(mapped.single == "1")
        #expect(mapped.plural == "2")
    }
}
