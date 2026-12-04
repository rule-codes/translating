import Testing

@testable import Translating

@Suite
struct `Glossary Tests` {
}

extension `Glossary Tests` {
    @Suite
    struct `ClosedRange Rendering` {

        @Test
        func `ClosedRange description matches the standard library rendering`() {
            #expect((1...5).description == "1...5")
        }

        @Test
        func `Translating.Text ClosedRange initializer still provides the localized phrase`() {
            let phrase = Translating.Text(1...5)
            #expect(phrase[.english] == "1 up to and including 5")
        }
    }

    @Suite
    struct `Phrase Content Integrity` {

        @Test
        func `in progress translates to en cours in French, distinct from done`() {
            #expect(Translating.Text.in_progress[.french] == "en cours")
            #expect(Translating.Text.in_progress[.french] != Translating.Text.done[.french])
        }
    }
}
