import Foundation
import Combine

class DictionaryStore: ObservableObject {
    @Published var words: [Word] = Word.sampleData
    @Published var favorites: Set<UUID> = []
    @Published var searchQuery: String = ""
    @Published var selectedLanguage: Language = .english
    @Published var selectedCategory: WordCategory = .all
    @Published var showFavoritesOnly: Bool = false

    var filteredWords: [Word] {
        words.filter { word in
            let matchesQuery = word.matches(query: searchQuery, in: selectedLanguage)
            let matchesCategory = selectedCategory == .all || word.category == selectedCategory
            let matchesFavorite = !showFavoritesOnly || favorites.contains(word.id)
            return matchesQuery && matchesCategory && matchesFavorite
        }
    }

    func toggleFavorite(_ word: Word) {
        if favorites.contains(word.id) {
            favorites.remove(word.id)
        } else {
            favorites.insert(word.id)
        }
    }

    func isFavorite(_ word: Word) -> Bool {
        favorites.contains(word.id)
    }
}
