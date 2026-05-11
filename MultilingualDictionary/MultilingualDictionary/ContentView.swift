import SwiftUI

struct ContentView: View {
    @StateObject private var store = DictionaryStore()

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Language picker
                Picker("언어", selection: $store.selectedLanguage) {
                    ForEach(Language.allCases) { lang in
                        Text("\(lang.flag) \(lang.displayName)").tag(lang)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top, 8)

                // Category filter
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(WordCategory.allCases) { cat in
                            Button(action: { store.selectedCategory = cat }) {
                                Text(cat.displayName)
                                    .font(.caption).bold()
                                    .padding(.horizontal, 12).padding(.vertical, 6)
                                    .background(
                                        store.selectedCategory == cat
                                            ? Color.accentColor
                                            : Color(.secondarySystemBackground)
                                    )
                                    .foregroundColor(
                                        store.selectedCategory == cat ? .white : .primary
                                    )
                                    .cornerRadius(20)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 10)
                }

                // Word list
                if store.filteredWords.isEmpty {
                    Spacer()
                    VStack(spacing: 12) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 48))
                            .foregroundColor(.secondary)
                        Text("검색 결과가 없어요")
                            .font(.headline)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(store.filteredWords) { word in
                                NavigationLink {
                                    WordDetailView(
                                        word: word,
                                        isFavorite: store.isFavorite(word),
                                        onFavorite: { store.toggleFavorite(word) }
                                    )
                                } label: {
                                    WordCardView(
                                        word: word,
                                        displayLanguage: store.selectedLanguage,
                                        isFavorite: store.isFavorite(word),
                                        onFavorite: { store.toggleFavorite(word) }
                                    )
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom)
                    }
                }
            }
            .navigationTitle("사전")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $store.searchQuery, prompt: "단어 검색...")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { store.showFavoritesOnly.toggle() }) {
                        Image(systemName: store.showFavoritesOnly ? "heart.fill" : "heart")
                            .foregroundColor(store.showFavoritesOnly ? .red : .gray)
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
