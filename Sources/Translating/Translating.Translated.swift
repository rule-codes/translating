public import IETF_BCP_47

extension Translating {
    public struct Translated<A> {

        package var `default`: A

        package var dictionary: [IETF.BCP.`47`.Tag: A]

        public init(
            `default`: A,
            dictionary: [IETF.BCP.`47`.Tag: A]
        ) {
            self.default = `default`
            self.dictionary = dictionary
        }
    }
}

extension Translating.Translated {
    public func map<B>(_ transform: (A) -> B) -> Translating.Translated<B> {
        Translating.Translated<B>(
            default: transform(self.default),
            dictionary: self.dictionary.mapValues(transform)
        )
    }

    public func flatMap<B>(_ transform: (A) -> Translating.Translated<B>) -> Translating.Translated<B> {
        let transformedDefault = transform(self.default)
        var combinedDictionary = transformedDefault.dictionary

        for (_, value) in self.dictionary {
            let transformedValue = transform(value)
            for (innerKey, innerValue) in transformedValue.dictionary {
                combinedDictionary[innerKey] = innerValue
            }
        }

        return Translating.Translated<B>(
            default: transformedDefault.default,
            dictionary: combinedDictionary
        )
    }
}

extension Translating.Translated {
    public func callAsFunction(language: IETF.BCP.`47`.Tag) -> A {
        self[language]
    }

    public func callAsFunction(with language: IETF.BCP.`47`.Tag) -> A {
        callAsFunction(language: language)
    }

    public func callAsFunction(in language: IETF.BCP.`47`.Tag) -> A {
        callAsFunction(language: language)
    }

    public func callAsFunction(for language: IETF.BCP.`47`.Tag) -> A {
        callAsFunction(language: language)
    }

    public func callAsFunction(_ language: IETF.BCP.`47`.Tag) -> A {
        callAsFunction(language: language)
    }
}

extension Translating.Translated {
    public init(_ a: A) {
        self = .init(default: a, dictionary: [:])
    }
}

extension Translating.Translated {
    public subscript(language: IETF.BCP.`47`.Tag) -> A {
        get {

            if let value = dictionary[language] {
                return value
            }

            return computeFallback(for: language)
        }
        set {
            dictionary[language] = newValue
        }
    }

    private func computeFallback(for language: IETF.BCP.`47`.Tag) -> A {
        let fallbackChain = getFallbackChain(for: language)

        for fallbackLanguage in fallbackChain {
            if let value = dictionary[fallbackLanguage] {
                return value
            }
        }

        return `default`
    }

    private func getFallbackChain(for language: IETF.BCP.`47`.Tag) -> [IETF.BCP.`47`.Tag] {
        languageFallbackChains[language] ?? [.english]
    }
}

private let languageFallbackChains: [IETF.BCP.`47`.Tag: [IETF.BCP.`47`.Tag]] = [
    .abkhazian: [.russian, .georgian, .english],
    .afar: [.amharic, .oromo, .somali, .tigrinya, .english],
    .afrikaans: [.dutch, .english],
    .akan: [.english],
    .albanian: [.italian, .english],
    .amharic: [.oromo, .somali, .tigrinya, .english],
    .arabic: [.english],
    .aragonese: [.spanish, .english],
    .armenian: [.english],
    .assamese: [.english],
    .`australian english`: [.english],
    .avaric: [.english],
    .avestan: [.english],
    .aymara: [.spanish, .english],
    .azerbaijani: [.english],
    .bambara: [.english],
    .bashkir: [.english],
    .basque: [.spanish, .french, .english],
    .belarusian: [.russian, .english],
    .bengali: [.english],
    .bihari: [.english],
    .bislama: [.english],
    .bosnian: [.english],
    .breton: [.french, .english],
    .bulgarian: [.english],
    .burmese: [.english],
    .catalan: [.spanish, .french, .portuguese, .english],
    .`canadian english`: [.english],
    .chamorro: [.english],
    .chechen: [.english],
    .chinese: [.english],
    .chuvash: [.english],
    .cornish: [.english],
    .corsican: [.french, .english],
    .cree: [.english],
    .croatian: [.english],
    .czech: [.english],
    .danish: [.english],
    .dutch: [.english],
    .dzongkha: [.english],
    .english: [],
    .esperanto: [.english],
    .estonian: [.russian, .english],
    .ewe: [.english],
    .faroese: [.danish, .english],
    .fijian: [.english],
    .finnish: [.swedish, .english],
    .french: [.english],
    .galician: [.spanish, .english],
    .`scottish gaelic`: [.english],
    .georgian: [.russian, .english],
    .german: [.english],
    .greek: [.english],
    .guarani: [.spanish, .english],
    .gujarati: [.english],
    .`haitian creole`: [.french, .english],
    .hausa: [.french, .english],
    .hebrew: [.english],
    .herero: [.english],
    .hindi: [.english],
    .`hiri motu`: [.english],
    .hungarian: [.english],
    .icelandic: [.english],
    .ido: [.english],
    .igbo: [.english],
    .indonesian: [.english],
    .interlingua: [.english],
    .interlingue: [.english],
    .inuktitut: [.english],
    .inupiak: [.english],
    .irish: [.english],
    .italian: [.english],
    .japanese: [.english],
    .javanese: [.indonesian, .english],
    .kannada: [.english],
    .kanuri: [.french, .english],
    .kashmiri: [.english],
    .kazakh: [.russian, .english],
    .khmer: [.english],
    .kikuyu: [.english],
    .kinyarwanda: [.english],
    .kirundi: [.english],
    .komi: [.english],
    .kongo: [.english],
    .korean: [.english],
    .kurdish: [.arabic, .english],
    .kwanyama: [.portuguese, .english],
    .kyrgyz: [.russian, .english],
    .lao: [.english],
    .latin: [.english],
    .latvian: [.russian, .english],
    .limburgish: [.dutch, .english],
    .lingala: [.french, .english],
    .lithuanian: [.russian, .english],
    .`luba katanga`: [.english],
    .luxembourgish: [.french, .german, .english],
    .macedonian: [.english],
    .malagasy: [.french, .english],
    .malay: [.english],
    .malayalam: [.english],
    .maltese: [.english],
    .manx: [.english],
    .maori: [.english],
    .marathi: [.english],
    .marshallese: [.english],
    .moldavian: [.russian, .english],
    .mongolian: [.english],
    .nauru: [.english],
    .navajo: [.english],
    .ndonga: [.english],
    .nepali: [.english],
    .`northern ndebele`: [.english],
    .norwegian: [.english],
    .`norwegian bokmal`: [.norwegian, .english],
    .`norwegian nynorsk`: [.norwegian, .english],
    .occitan: [.spanish, .english],
    .ojibwe: [.english],
    .oriya: [.english],
    .oromo: [.english],
    .ossetian: [.russian, .english],
    .pali: [.english],
    .persian: [.arabic, .english],
    .polish: [.english],
    .portuguese: [.english],
    .punjabi: [.english],
    .quechua: [.spanish, .english],
    .romanian: [.russian, .english],
    .romansh: [.french, .italian, .german, .english],
    .russian: [.english],
    .sami: [.norwegian, .english],
    .samoan: [.english],
    .sango: [.french, .english],
    .sanskrit: [.english],
    .serbian: [.albanian, .english],
    .`serbo croatian`: [.english],
    .sesotho: [.english],
    .setswana: [.english],
    .shona: [.english],
    .sindhi: [.urdu, .english],
    .sinhalese: [.english],
    .slovak: [.german, .english],
    .slovenian: [.english],
    .somali: [.english],
    .`southern ndebele`: [.english],
    .spanish: [.english],
    .sundanese: [.english],
    .swahili: [.english],
    .swati: [.english],
    .swedish: [.english],
    .tagalog: [.english],
    .tahitian: [.english],
    .tajik: [.russian, .english],
    .tamil: [.malay, .english],
    .tatar: [.english],
    .telugu: [.english],
    .thai: [.english],
    .tibetan: [.chinese, .english],
    .tigrinya: [.arabic, .italian, .english],
    .tonga: [.english],
    .tsonga: [.afrikaans, .english],
    .turkish: [.english],
    .turkmen: [.russian, .english],
    .twi: [.english],
    .`british english`: [.english],
    .ukrainian: [.english],
    .urdu: [.english],
    .`american english`: [.english],
    .uyghur: [.chinese, .english],
    .uzbek: [.english],
    .venda: [.english],
    .vietnamese: [.english],
    .volapuk: [.english],
    .wallon: [.french, .english],
    .welsh: [.english],
    .`western frisian`: [.dutch, .english],
    .wolof: [.french, .arabic, .english],
    .xhosa: [.english],
    .yoruba: [.english],
    .zulu: [.english],
]

extension Translating.Translated {
    var allCases: [A] {
        self.dictionary.compactMap { $0.value }
    }
}

extension Translating.Translated {
    public var abkhazian: A {
        get {
            self[.abkhazian]
        }
        set {
            self[.abkhazian] = newValue
        }
    }
    public var afar: A {
        get {
            self[.afar]
        }
        set {
            self[.afar] = newValue
        }
    }
    public var afrikaans: A {
        get {
            self[.afrikaans]
        }
        set {
            self[.afrikaans] = newValue
        }
    }

    public var akan: A {
        get {
            self[.akan]
        }
        set {
            self[.akan] = newValue
        }
    }
    public var albanian: A {
        get {
            self[.albanian]
        }
        set {
            self[.albanian] = newValue
        }
    }

    public var amharic: A {
        get {
            self[.amharic]
        }
        set {
            self[.amharic] = newValue
        }
    }

    public var arabic: A {
        get {
            self[.arabic]
        }
        set {
            self[.arabic] = newValue
        }
    }

    public var aragonese: A {
        get {
            self[.aragonese]
        }
        set {
            self[.aragonese] = newValue
        }
    }

    public var armenian: A {
        get {
            self[.armenian]
        }
        set {
            self[.armenian] = newValue
        }
    }

    public var assamese: A {
        get {
            self[.assamese]
        }
        set {
            self[.assamese] = newValue
        }
    }

    public var `australian english`: A {
        get {
            self[.`australian english`]
        }
        set {
            self[.`australian english`] = newValue
        }
    }

    public var avaric: A {
        get {
            self[.avaric]
        }
        set {
            self[.avaric] = newValue
        }
    }

    public var avestan: A {
        get {
            self[.avestan]
        }
        set {
            self[.avestan] = newValue
        }
    }

    public var aymara: A {
        get {
            self[.aymara]
        }
        set {
            self[.aymara] = newValue
        }
    }

    public var azerbaijani: A {
        get {
            self[.azerbaijani]
        }
        set {
            self[.azerbaijani] = newValue
        }
    }

    public var bambara: A {
        get {
            self[.bambara]
        }
        set {
            self[.bambara] = newValue
        }
    }

    public var bashkir: A {
        get {
            self[.bashkir]
        }
        set {
            self[.bashkir] = newValue
        }
    }

    public var basque: A {
        get {
            self[.basque]
        }
        set {
            self[.basque] = newValue
        }
    }

    public var belarusian: A {
        get {
            self[.belarusian]
        }
        set {
            self[.belarusian] = newValue
        }
    }

    public var bengali: A {
        get {
            self[.bengali]
        }
        set {
            self[.bengali] = newValue
        }
    }

    public var bihari: A {
        get {
            self[.bihari]
        }
        set {
            self[.bihari] = newValue
        }
    }

    public var bislama: A {
        get {
            self[.bislama]
        }
        set {
            self[.bislama] = newValue
        }
    }

    public var bosnian: A {
        get {
            self[.bosnian]
        }
        set {
            self[.bosnian] = newValue
        }
    }

    public var breton: A {
        get {
            self[.breton]
        }
        set {
            self[.breton] = newValue
        }
    }

    public var bulgarian: A {
        get {
            self[.bulgarian]
        }
        set {
            self[.bulgarian] = newValue
        }
    }

    public var burmese: A {
        get {
            self[.burmese]
        }
        set {
            self[.burmese] = newValue
        }
    }

    public var catalan: A {
        get {
            self[.catalan]
        }
        set {
            self[.catalan] = newValue
        }
    }

    public var `canadian english`: A {
        get {
            self[.`canadian english`]
        }
        set {
            self[.`canadian english`] = newValue
        }
    }

    public var chamorro: A {
        get {
            self[.chamorro]
        }
        set {
            self[.chamorro] = newValue
        }
    }

    public var chechen: A {
        get {
            self[.chechen]
        }
        set {
            self[.chechen] = newValue
        }
    }

    public var chinese: A {
        get {
            self[.chinese]
        }
        set {
            self[.chinese] = newValue
        }
    }

    public var chuvash: A {
        get {
            self[.chuvash]
        }
        set {
            self[.chuvash] = newValue
        }
    }

    public var cornish: A {
        get {
            self[.cornish]
        }
        set {
            self[.cornish] = newValue
        }
    }

    public var corsican: A {
        get {
            self[.corsican]
        }
        set {
            self[.corsican] = newValue
        }
    }

    public var cree: A {
        get {
            self[.cree]
        }
        set {
            self[.cree] = newValue
        }
    }

    public var croatian: A {
        get {
            self[.croatian]
        }
        set {
            self[.croatian] = newValue
        }
    }

    public var czech: A {
        get {
            self[.czech]
        }
        set {
            self[.czech] = newValue
        }
    }

    public var danish: A {
        get {
            self[.danish]
        }
        set {
            self[.danish] = newValue
        }
    }

    public var dutch: A {
        get {
            self[.dutch]
        }
        set {
            self[.dutch] = newValue
        }
    }

    public var dzongkha: A {
        get {
            self[.dzongkha]
        }
        set {
            self[.dzongkha] = newValue
        }
    }

    public var english: A {
        get {
            self[.english]
        }
        set {
            self[.english] = newValue
        }
    }

    public var esperanto: A {
        get {
            self[.esperanto]
        }
        set {
            self[.esperanto] = newValue
        }
    }

    public var estonian: A {
        get {
            self[.estonian]
        }
        set {
            self[.estonian] = newValue
        }
    }

    public var ewe: A {
        get {
            self[.ewe]
        }
        set {
            self[.ewe] = newValue
        }
    }
    public var faroese: A {
        get {
            self[.faroese]
        }
        set {
            self[.faroese] = newValue
        }
    }

    public var fijian: A {
        get {
            self[.fijian]
        }
        set {
            self[.fijian] = newValue
        }
    }

    public var finnish: A {
        get {
            self[.finnish]
        }
        set {
            self[.finnish] = newValue
        }
    }

    public var french: A {
        get {
            self[.french]
        }
        set {
            self[.french] = newValue
        }
    }

    public var galician: A {
        get {
            self[.galician]
        }
        set {
            self[.galician] = newValue
        }
    }

    public var `scottish gaelic`: A {
        get {
            self[.`scottish gaelic`]
        }
        set {
            self[.`scottish gaelic`] = newValue
        }
    }

    public var georgian: A {
        get {
            self[.georgian]
        }
        set {
            self[.georgian] = newValue
        }
    }

    public var german: A {
        get {
            self[.german]
        }
        set {
            self[.german] = newValue
        }
    }

    public var greek: A {
        get {
            self[.greek]
        }
        set {
            self[.greek] = newValue
        }
    }

    public var guarani: A {
        get {
            self[.guarani]
        }
        set {
            self[.guarani] = newValue
        }
    }

    public var gujarati: A {
        get {
            self[.gujarati]
        }
        set {
            self[.gujarati] = newValue
        }
    }

    public var `haitian creole`: A {
        get {
            self[.`haitian creole`]
        }
        set {
            self[.`haitian creole`] = newValue
        }
    }

    public var hausa: A {
        get {
            self[.hausa]
        }
        set {
            self[.hausa] = newValue
        }
    }

    public var hebrew: A {
        get {
            self[.hebrew]
        }
        set {
            self[.hebrew] = newValue
        }
    }

    public var herero: A {
        get {
            self[.herero]
        }
        set {
            self[.herero] = newValue
        }
    }

    public var hindi: A {
        get {
            self[.hindi]
        }
        set {
            self[.hindi] = newValue
        }
    }

    public var `hiri motu`: A {
        get {
            self[.`hiri motu`]
        }
        set {
            self[.`hiri motu`] = newValue
        }
    }

    public var hungarian: A {
        get {
            self[.hungarian]
        }
        set {
            self[.hungarian] = newValue
        }
    }

    public var icelandic: A {
        get {
            self[.icelandic]
        }
        set {
            self[.icelandic] = newValue
        }
    }

    public var ido: A {
        get {
            self[.ido]
        }
        set {
            self[.ido] = newValue
        }
    }

    public var igbo: A {
        get {
            self[.igbo]
        }
        set {
            self[.igbo] = newValue
        }
    }

    public var indonesian: A {
        get {
            self[.indonesian]
        }
        set {
            self[.indonesian] = newValue
        }
    }

    public var interlingua: A {
        get {
            self[.interlingua]
        }
        set {
            self[.interlingua] = newValue
        }
    }

    public var interlingue: A {
        get {
            self[.interlingue]
        }
        set {
            self[.interlingue] = newValue
        }
    }

    public var inuktitut: A {
        get {
            self[.inuktitut]
        }
        set {
            self[.inuktitut] = newValue
        }
    }

    public var inupiak: A {
        get {
            self[.inupiak]
        }
        set {
            self[.inupiak] = newValue
        }
    }

    public var irish: A {
        get {
            self[.irish]
        }
        set {
            self[.irish] = newValue
        }
    }

    public var italian: A {
        get {
            self[.italian]
        }
        set {
            self[.italian] = newValue
        }
    }

    public var japanese: A {
        get {
            self[.japanese]
        }
        set {
            self[.japanese] = newValue
        }
    }

    public var javanese: A {
        get {
            self[.javanese]
        }
        set {
            self[.javanese] = newValue
        }
    }

    public var kannada: A {
        get {
            self[.kannada]
        }
        set {
            self[.kannada] = newValue
        }
    }

    public var kanuri: A {
        get {
            self[.kanuri]
        }
        set {
            self[.kanuri] = newValue
        }
    }

    public var kashmiri: A {
        get {
            self[.kashmiri]
        }
        set {
            self[.kashmiri] = newValue
        }
    }

    public var kazakh: A {
        get {
            self[.kazakh]
        }
        set {
            self[.kazakh] = newValue
        }
    }

    public var khmer: A {
        get {
            self[.khmer]
        }
        set {
            self[.khmer] = newValue
        }
    }

    public var kikuyu: A {
        get {
            self[.kikuyu]
        }
        set {
            self[.kikuyu] = newValue
        }
    }

    public var kinyarwanda: A {
        get {
            self[.kinyarwanda]
        }
        set {
            self[.kinyarwanda] = newValue
        }
    }

    public var kirundi: A {
        get {
            self[.kirundi]
        }
        set {
            self[.kirundi] = newValue
        }
    }

    public var korean: A {
        get {
            self[.korean]
        }
        set {
            self[.korean] = newValue
        }
    }

    public var komi: A {
        get {
            self[.komi]
        }
        set {
            self[.komi] = newValue
        }
    }

    public var kongo: A {
        get {
            self[.kongo]
        }
        set {
            self[.kongo] = newValue
        }
    }
    public var kurdish: A {
        get {
            self[.kurdish]
        }
        set {
            self[.kurdish] = newValue
        }
    }

    public var kwanyama: A {
        get {
            self[.kwanyama]
        }
        set {
            self[.kwanyama] = newValue
        }
    }

    public var kyrgyz: A {
        get {
            self[.kyrgyz]
        }
        set {
            self[.kyrgyz] = newValue
        }
    }

    public var lao: A {
        get {
            self[.lao]
        }
        set {
            self[.lao] = newValue
        }
    }

    public var latin: A {
        get {
            self[.latin]
        }
        set {
            self[.latin] = newValue
        }
    }

    public var latvian: A {
        get {
            self[.latvian]
        }
        set {
            self[.latvian] = newValue
        }
    }

    public var limburgish: A {
        get {
            self[.limburgish]
        }
        set {
            self[.limburgish] = newValue
        }
    }

    public var lingala: A {
        get {
            self[.lingala]
        }
        set {
            self[.lingala] = newValue
        }
    }

    public var lithuanian: A {
        get {
            self[.lithuanian]
        }
        set {
            self[.lithuanian] = newValue
        }
    }

    public var `luba katanga`: A {
        get {
            self[.`luba katanga`]
        }
        set {
            self[.`luba katanga`] = newValue
        }
    }

    public var luxembourgish: A {
        get {
            self[.luxembourgish]
        }
        set {
            self[.luxembourgish] = newValue
        }
    }

    public var macedonian: A {
        get {
            self[.macedonian]
        }
        set {
            self[.macedonian] = newValue
        }
    }

    public var malagasy: A {
        get {
            self[.malagasy]
        }
        set {
            self[.malagasy] = newValue
        }
    }

    public var malay: A {
        get {
            self[.malay]
        }
        set {
            self[.malay] = newValue
        }
    }

    public var malayalam: A {
        get {
            self[.malayalam]
        }
        set {
            self[.malayalam] = newValue
        }
    }

    public var maltese: A {
        get {
            self[.maltese]
        }
        set {
            self[.maltese] = newValue
        }
    }

    public var manx: A {
        get {
            self[.manx]
        }
        set {
            self[.manx] = newValue
        }
    }

    public var maori: A {
        get {
            self[.maori]
        }
        set {
            self[.maori] = newValue
        }
    }

    public var marathi: A {
        get {
            self[.marathi]
        }
        set {
            self[.marathi] = newValue
        }
    }

    public var marshallese: A {
        get {
            self[.marshallese]
        }
        set {
            self[.marshallese] = newValue
        }
    }

    public var moldavian: A {
        get {
            self[.moldavian]
        }
        set {
            self[.moldavian] = newValue
        }
    }

    public var mongolian: A {
        get {
            self[.mongolian]
        }
        set {
            self[.mongolian] = newValue
        }
    }

    public var nauru: A {
        get {
            self[.nauru]
        }
        set {
            self[.nauru] = newValue
        }
    }

    public var navajo: A {
        get {
            self[.navajo]
        }
        set {
            self[.navajo] = newValue
        }
    }

    public var ndonga: A {
        get {
            self[.ndonga]
        }
        set {
            self[.ndonga] = newValue
        }
    }

    public var nepali: A {
        get {
            self[.nepali]
        }
        set {
            self[.nepali] = newValue
        }
    }

    public var `northern ndebele`: A {
        get {
            self[.`northern ndebele`]
        }
        set {
            self[.`northern ndebele`] = newValue
        }
    }

    public var norwegian: A {
        get {
            self[.norwegian]
        }
        set {
            self[.norwegian] = newValue
        }
    }

    public var `norwegian bokmal`: A {
        get {
            self[.`norwegian bokmal`]
        }
        set {
            self[.`norwegian bokmal`] = newValue
        }
    }

    public var `norwegian nynorsk`: A {
        get {
            self[.`norwegian nynorsk`]
        }
        set {
            self[.`norwegian nynorsk`] = newValue
        }
    }

    public var occitan: A {
        get {
            self[.occitan]
        }
        set {
            self[.occitan] = newValue
        }
    }

    public var ojibwe: A {
        get {
            self[.ojibwe]
        }
        set {
            self[.ojibwe] = newValue
        }
    }

    public var oriya: A {
        get {
            self[.oriya]
        }
        set {
            self[.oriya] = newValue
        }
    }

    public var oromo: A {
        get {
            self[.oromo]
        }
        set {
            self[.oromo] = newValue
        }
    }

    public var ossetian: A {
        get {
            self[.ossetian]
        }
        set {
            self[.ossetian] = newValue
        }
    }

    public var pali: A {
        get {
            self[.pali]
        }
        set {
            self[.pali] = newValue
        }
    }

    public var persian: A {
        get {
            self[.persian]
        }
        set {
            self[.persian] = newValue
        }
    }

    public var polish: A {
        get {
            self[.polish]
        }
        set {
            self[.polish] = newValue
        }
    }

    public var portuguese: A {
        get {
            self[.portuguese]
        }
        set {
            self[.portuguese] = newValue
        }
    }

    public var punjabi: A {
        get {
            self[.punjabi]
        }
        set {
            self[.punjabi] = newValue
        }
    }

    public var quechua: A {
        get {
            self[.quechua]
        }
        set {
            self[.quechua] = newValue
        }
    }

    public var romanian: A {
        get {
            self[.romanian]
        }
        set {
            self[.romanian] = newValue
        }
    }

    public var romansh: A {
        get {
            self[.romansh]
        }
        set {
            self[.romansh] = newValue
        }
    }

    public var russian: A {
        get {
            self[.russian]
        }
        set {
            self[.russian] = newValue
        }
    }

    public var sami: A {
        get {
            self[.sami]
        }
        set {
            self[.sami] = newValue
        }
    }

    public var samoan: A {
        get {
            self[.samoan]
        }
        set {
            self[.samoan] = newValue
        }
    }

    public var sango: A {
        get {
            self[.sango]
        }
        set {
            self[.sango] = newValue
        }
    }

    public var sanskrit: A {
        get {
            self[.sanskrit]
        }
        set {
            self[.sanskrit] = newValue
        }
    }

    public var serbian: A {
        get {
            self[.serbian]
        }
        set {
            self[.serbian] = newValue
        }
    }

    public var `serbo croatian`: A {
        get {
            self[.`serbo croatian`]
        }
        set {
            self[.`serbo croatian`] = newValue
        }
    }

    public var sesotho: A {
        get {
            self[.sesotho]
        }
        set {
            self[.sesotho] = newValue
        }
    }

    public var setswana: A {
        get {
            self[.setswana]
        }
        set {
            self[.setswana] = newValue
        }
    }

    public var shona: A {
        get {
            self[.shona]
        }
        set {
            self[.shona] = newValue
        }
    }

    public var sindhi: A {
        get {
            self[.sindhi]
        }
        set {
            self[.sindhi] = newValue
        }
    }

    public var sinhalese: A {
        get {
            self[.sinhalese]
        }
        set {
            self[.sinhalese] = newValue
        }
    }

    public var slovak: A {
        get {
            self[.slovak]
        }
        set {
            self[.slovak] = newValue
        }
    }

    public var slovenian: A {
        get {
            self[.slovenian]
        }
        set {
            self[.slovenian] = newValue
        }
    }

    public var somali: A {
        get {
            self[.somali]
        }
        set {
            self[.somali] = newValue
        }
    }

    public var `southern ndebele`: A {
        get {
            self[.`southern ndebele`]
        }
        set {
            self[.`southern ndebele`] = newValue
        }
    }

    public var spanish: A {
        get {
            self[.spanish]
        }
        set {
            self[.spanish] = newValue
        }
    }

    public var sundanese: A {
        get {
            self[.sundanese]
        }
        set {
            self[.sundanese] = newValue
        }
    }

    public var swahili: A {
        get {
            self[.swahili]
        }
        set {
            self[.swahili] = newValue
        }
    }

    public var swati: A {
        get {
            self[.swati]
        }
        set {
            self[.swati] = newValue
        }
    }

    public var swedish: A {
        get {
            self[.swedish]
        }
        set {
            self[.swedish] = newValue
        }
    }

    public var tagalog: A {
        get {
            self[.tagalog]
        }
        set {
            self[.tagalog] = newValue
        }
    }

    public var tahitian: A {
        get {
            self[.tahitian]
        }
        set {
            self[.tahitian] = newValue
        }
    }

    public var tajik: A {
        get {
            self[.tajik]
        }
        set {
            self[.tajik] = newValue
        }
    }

    public var tamil: A {
        get {
            self[.tamil]
        }
        set {
            self[.tamil] = newValue
        }
    }

    public var tatar: A {
        get {
            self[.tatar]
        }
        set {
            self[.tatar] = newValue
        }
    }

    public var telugu: A {
        get {
            self[.telugu]
        }
        set {
            self[.telugu] = newValue
        }
    }

    public var thai: A {
        get {
            self[.thai]
        }
        set {
            self[.thai] = newValue
        }
    }

    public var tibetan: A {
        get {
            self[.tibetan]
        }
        set {
            self[.tibetan] = newValue
        }
    }

    public var tigrinya: A {
        get {
            self[.tigrinya]
        }
        set {
            self[.tigrinya] = newValue
        }
    }

    public var tonga: A {
        get {
            self[.tonga]
        }
        set {
            self[.tonga] = newValue
        }
    }

    public var tsonga: A {
        get {
            self[.tsonga]
        }
        set {
            self[.tsonga] = newValue
        }
    }

    public var turkish: A {
        get {
            self[.turkish]
        }
        set {
            self[.turkish] = newValue
        }
    }

    public var turkmen: A {
        get {
            self[.turkmen]
        }
        set {
            self[.turkmen] = newValue
        }
    }

    public var twi: A {
        get {
            self[.twi]
        }
        set {
            self[.twi] = newValue
        }
    }

    public var `british english`: A {
        get {
            self[.`british english`]
        }
        set {
            self[.`british english`] = newValue
        }
    }

    public var ukrainian: A {
        get {
            self[.ukrainian]
        }
        set {
            self[.ukrainian] = newValue
        }
    }

    public var urdu: A {
        get {
            self[.urdu]
        }
        set {
            self[.urdu] = newValue
        }
    }

    public var `american english`: A {
        get {
            self[.`american english`]
        }
        set {
            self[.`american english`] = newValue
        }
    }

    public var uyghur: A {
        get {
            self[.uyghur]
        }
        set {
            self[.uyghur] = newValue
        }
    }

    public var uzbek: A {
        get {
            self[.uzbek]
        }
        set {
            self[.uzbek] = newValue
        }
    }

    public var venda: A {
        get {
            self[.venda]
        }
        set {
            self[.venda] = newValue
        }
    }

    public var vietnamese: A {
        get {
            self[.vietnamese]
        }
        set {
            self[.vietnamese] = newValue
        }
    }

    public var volapuk: A {
        get {
            self[.volapuk]
        }
        set {
            self[.volapuk] = newValue
        }
    }

    public var wallon: A {
        get {
            self[.wallon]
        }
        set {
            self[.wallon] = newValue
        }
    }

    public var welsh: A {
        get {
            self[.welsh]
        }
        set {
            self[.welsh] = newValue
        }
    }

    public var `western frisian`: A {
        get {
            self[.`western frisian`]
        }
        set {
            self[.`western frisian`] = newValue
        }
    }

    public var wolof: A {
        get {
            self[.wolof]
        }
        set {
            self[.wolof] = newValue
        }
    }

    public var xhosa: A {
        get {
            self[.xhosa]
        }
        set {
            self[.xhosa] = newValue
        }
    }

    public var yoruba: A {
        get {
            self[.yoruba]
        }
        set {
            self[.yoruba] = newValue
        }
    }

    public var zulu: A {
        get {
            self[.zulu]
        }
        set {
            self[.zulu] = newValue
        }
    }
}

extension Translating.Translated: Codable where A: Codable {}
extension Translating.Translated: Sendable where A: Sendable {}
extension Translating.Translated: Equatable where A: Equatable {}
extension Translating.Translated: Hashable where A: Hashable {}

extension Translating.Translated: ExpressibleByDictionaryLiteral
where A: RangeReplaceableCollection {
    public typealias Key = IETF.BCP.`47`.Tag
    public typealias Value = A

    /// The English entry is the default; without one, the first entry is; an empty literal is empty.
    public init(dictionaryLiteral elements: (IETF.BCP.`47`.Tag, A)...) {
        let dictionary = Dictionary(uniqueKeysWithValues: elements)
        self.init(default: dictionary[.english] ?? elements.first?.1 ?? A(), dictionary: dictionary)
    }
}

extension Translating.Translated<String> {

    public static func + (lhs: Self, rhs: Self) -> Self {
        let allKeys = Set(lhs.dictionary.keys).union(rhs.dictionary.keys)

        let newTranslations = Dictionary(
            uniqueKeysWithValues: allKeys.map { ($0, lhs[$0] + rhs[$0]) }
        )

        return Self(
            default: lhs.default + rhs.default,
            dictionary: newTranslations
        )
    }

    public static func + (lhs: Self, rhs: String) -> Self {
        let newTranslations = lhs.dictionary.mapValues { $0 + rhs }
        return Self(default: lhs.default + rhs, dictionary: newTranslations)
    }

    public static func + (lhs: String, rhs: Self) -> Self {
        let newTranslations = rhs.dictionary.mapValues { lhs + $0 }
        return Self(default: lhs + rhs.default, dictionary: newTranslations)
    }
}

extension Translating.Translated {

    private enum CodingKeys: String, CodingKey {
        case `default`
        case dictionary
    }
}

extension Translating.Translated<Translating.Plural<String>> {
    public static let year: Self = .init(
        default: .init(single: "year", plural: "years"),
        dictionary: [
            .dutch: .init(single: "jaar", plural: "jaren"),
            .english: .init(single: "year", plural: "years"),
            .french: .init(single: "année", plural: "ans"),
            .german: .init(single: "Jahr", plural: "Jahren"),
            .spanish: .init(single: "año", plural: "años"),
        ]
    )
    public static let month: Self = .init(
        default: .init(single: "month", plural: "months"),
        dictionary: [
            .dutch: .init(single: "maand", plural: "maanden"),
            .english: .init(single: "month", plural: "months"),
            .french: .init(single: "mois", plural: "mois"),
            .german: .init(single: "Monat", plural: "Monate"),
            .spanish: .init(single: "mes", plural: "meses"),
        ]
    )

    public static let week: Self = .init(
        default: .init(single: "week", plural: "weeks"),
        dictionary: [
            .dutch: .init(single: "week", plural: "weken"),
            .english: .init(single: "week", plural: "weeks"),
            .french: .init(single: "semaine", plural: "semaines"),
            .german: .init(single: "Woche", plural: "Wochen"),
            .spanish: .init(single: "semana", plural: "semanas"),
        ]
    )

    public static let day: Self = .init(
        default: .init(single: "day", plural: "days"),
        dictionary: [
            .dutch: .init(single: "dag", plural: "dagen"),
            .english: .init(single: "day", plural: "days"),
            .french: .init(single: "jour", plural: "jours"),
            .german: .init(single: "Tag", plural: "Tagen"),
            .spanish: .init(single: "día", plural: "días"),
        ]
    )

    public static let hour: Self = .init(
        default: .init(single: "hour", plural: "hours"),
        dictionary: [
            .dutch: .init(single: "uur", plural: "uren"),
            .english: .init(single: "hour", plural: "hours"),
            .french: .init(single: "heure", plural: "heures"),
            .german: .init(single: "Stunde", plural: "Stunden"),
            .spanish: .init(single: "hora", plural: "horas"),
        ]
    )

    public static let minute: Self = .init(
        default: .init(single: "minute", plural: "minutes"),
        dictionary: [
            .dutch: .init(single: "minuut", plural: "minuten"),
            .english: .init(single: "minute", plural: "minutes"),
            .french: .init(single: "minute", plural: "minutes"),
            .german: .init(single: "Minute", plural: "Minuten"),
            .spanish: .init(single: "minuto", plural: "minutos"),
        ]
    )

    public static let second: Self = .init(
        default: .init(single: "second", plural: "seconds"),
        dictionary: [
            .dutch: .init(single: "seconde", plural: "seconden"),
            .english: .init(single: "second", plural: "seconds"),
            .french: .init(single: "seconde", plural: "secondes"),
            .german: .init(single: "Sekunde", plural: "Sekunden"),
            .spanish: .init(single: "segundo", plural: "segundos"),
        ]
    )
}
