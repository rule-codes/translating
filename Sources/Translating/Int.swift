extension Int {
    public var years: Translating.Text { self.counted(.year) }

    public var months: Translating.Text { self.counted(.month) }

    public var weeks: Translating.Text { self.counted(.week) }

    public var days: Translating.Text { self.counted(.day) }

    public var hours: Translating.Text { self.counted(.hour) }

    public var minutes: Translating.Text { self.counted(.minute) }

    public var seconds: Translating.Text { self.counted(.second) }

    /// The count followed by the unit, singular for one and plural otherwise.
    private func counted(
        _ unit: Translating.Translated<Translating.Plural<String>>
    )
        -> Translating.Text
    {
        unit.map { plural in "\(self) " + (self == 1 ? plural.single : plural.plural) }
    }
}
