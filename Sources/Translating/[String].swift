extension [String] {
    package func punctuated(sign: String) -> [String] {
        let trim: Set<Character> = [";", ".", ","]
        let items = self.map { item in
            String(item.drop(while: trim.contains).reversed().drop(while: trim.contains).reversed())
        }
        return items.indices.map { index in
            switch items.distance(from: index, to: items.endIndex) {
            case 1: "\(items[index])."
            case 2: "\(items[index]); \(sign)"
            default: "\(items[index]);"
            }
        }
    }
}
