extension [String] {
    package func punctuated(sign: String) -> [String] {
        self.trimmedOfPunctuation.punctuating(sign: sign)
    }

    package var trimmedOfPunctuation: [String] {
        let trim: (Character) -> Bool = { $0 == ";" || $0 == "." || $0 == "," }
        return self.map { item in
            String(item.drop(while: trim).reversed().drop(while: trim).reversed())
        }
    }

    package func punctuating(sign: String) -> [String] {
        self.indices.map { index in
            switch self.distance(from: index, to: self.endIndex) {
            case 1: "\(self[index])."
            case 2: "\(self[index]); \(sign)"
            default: "\(self[index]);"
            }
        }
    }
}
