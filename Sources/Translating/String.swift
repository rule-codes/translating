extension String {
    static let period: Self = "."
    static let comma: Self = ","
    static let semicolon: Self = ";"
    static let questionmark: Self = "?"
    static let space: Self = "\u{00a0}"

    var period: String { self.ending(with: ".") }

    var semicolon: String { self.ending(with: ";") }

    var colon: String { self.ending(with: ":") }

    var comma: String { self.ending(with: ",") }

    var questionmark: String { self.ending(with: "?") }

    private func ending(with mark: Character) -> String {
        guard let last = self.last, last != mark else { return self }
        return self + String(mark)
    }
}
