public import IETF_BCP_47

/// Values given in several languages, chosen by a BCP 47 language tag.
public enum Translating {}

extension Translating {
    /// Text in several languages.
    public typealias Text = Translated<String>
}

extension Translating {

    /// Every language this package names.
    public static let languages: Set<IETF.BCP.`47`.Tag> = [
        .abkhazian, .afar, .afrikaans, .akan, .albanian, .amharic, .arabic,
        .aragonese, .armenian, .assamese, .avaric, .avestan, .aymara,
        .azerbaijani, .bambara, .bashkir, .basque, .belarusian, .bengali,
        .bihari, .bislama, .bosnian, .breton, .bulgarian, .burmese,
        .catalan, .chamorro, .chechen, .chinese, .chuvash, .cornish,
        .corsican, .cree, .croatian, .czech, .danish, .dutch, .dzongkha,
        .english, .esperanto, .estonian, .ewe, .faroese, .fijian, .finnish,
        .french, .galician, .`scottish gaelic`, .georgian, .german, .greek,
        .guarani, .gujarati, .`haitian creole`, .hausa, .hebrew, .herero,
        .hindi, .`hiri motu`, .hungarian, .icelandic, .ido, .igbo,
        .indonesian, .interlingua, .interlingue, .inuktitut, .inupiak,
        .irish, .italian, .japanese, .javanese, .kannada, .kanuri,
        .kashmiri, .kazakh, .khmer, .kikuyu, .kinyarwanda, .kirundi,
        .komi, .kongo, .korean, .kurdish, .kwanyama, .kyrgyz, .lao,
        .latin, .latvian, .limburgish, .lingala, .lithuanian, .`luba katanga`,
        .luxembourgish, .macedonian, .malagasy, .malay, .malayalam,
        .maltese, .manx, .maori, .marathi, .marshallese, .moldavian,
        .mongolian, .nauru, .navajo, .ndonga, .nepali, .`northern ndebele`,
        .norwegian, .`norwegian bokmal`, .`norwegian nynorsk`, .occitan, .ojibwe,
        .oriya, .oromo, .ossetian, .pali, .persian, .polish, .portuguese,
        .punjabi, .quechua, .romanian, .romansh, .russian, .sami, .samoan,
        .sango, .sanskrit, .serbian, .`serbo croatian`, .sesotho, .setswana,
        .shona, .sindhi, .sinhalese, .slovak, .slovenian, .somali,
        .`southern ndebele`, .spanish, .sundanese, .swahili, .swati, .swedish,
        .tagalog, .tahitian, .tajik, .tamil, .tatar, .telugu, .thai,
        .tibetan, .tigrinya, .tonga, .tsonga, .turkish, .turkmen, .twi,
        .ukrainian, .urdu, .uyghur, .uzbek, .venda, .vietnamese, .volapuk,
        .wallon, .welsh, .`western frisian`, .wolof, .xhosa, .yoruba, .zulu,
        .`australian english`, .`canadian english`, .`british english`, .`american english`,
    ]
}
