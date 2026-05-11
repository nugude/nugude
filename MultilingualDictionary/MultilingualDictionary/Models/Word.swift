import Foundation

enum Language: String, CaseIterable, Identifiable {
    case english = "en"
    case german = "de"
    case korean = "ko"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .english: return "English"
        case .german: return "Deutsch"
        case .korean: return "한국어"
        }
    }

    var flag: String {
        switch self {
        case .english: return "🇺🇸"
        case .german: return "🇩🇪"
        case .korean: return "🇰🇷"
        }
    }
}

enum WordCategory: String, CaseIterable, Identifiable {
    case all = "all"
    case noun = "noun"
    case verb = "verb"
    case adjective = "adjective"
    case adverb = "adverb"
    case phrase = "phrase"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .all: return "전체"
        case .noun: return "명사"
        case .verb: return "동사"
        case .adjective: return "형용사"
        case .adverb: return "부사"
        case .phrase: return "구문"
        }
    }
}

struct Translation {
    let language: Language
    let word: String
    let pronunciation: String?
    let definition: String
    let examples: [String]
}

struct Word: Identifiable {
    let id: UUID
    let category: WordCategory
    let translations: [Language: Translation]

    init(id: UUID = UUID(), category: WordCategory, translations: [Language: Translation]) {
        self.id = id
        self.category = category
        self.translations = translations
    }

    func translation(for language: Language) -> Translation? {
        translations[language]
    }

    func matches(query: String, in language: Language) -> Bool {
        guard !query.isEmpty else { return true }
        let q = query.lowercased()
        guard let t = translations[language] else { return false }
        return t.word.lowercased().contains(q) || t.definition.lowercased().contains(q)
    }
}
