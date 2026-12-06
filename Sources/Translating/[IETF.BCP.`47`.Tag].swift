extension [IETF.BCP.`47`.Tag] {

    public func sort() -> Self {
        self.sorted { language1, language2 in
            "\(language1)" < "\(language2)"
        }
    }
}
