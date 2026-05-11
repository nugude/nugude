import SwiftUI

struct WordDetailView: View {
    let word: Word
    let isFavorite: Bool
    let onFavorite: () -> Void
    @State private var selectedTab: Language = .english

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Language tab selector
                HStack(spacing: 0) {
                    ForEach(Language.allCases) { lang in
                        Button(action: { selectedTab = lang }) {
                            VStack(spacing: 4) {
                                Text(lang.flag).font(.title2)
                                Text(lang.displayName)
                                    .font(.caption).bold()
                                    .foregroundColor(selectedTab == lang ? .accentColor : .secondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 10)
                            .background(
                                selectedTab == lang
                                    ? Color.accentColor.opacity(0.1)
                                    : Color.clear
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)

                if let t = word.translation(for: selectedTab) {
                    translationSection(t)
                }

                // All translations
                VStack(alignment: .leading, spacing: 12) {
                    Text("모든 언어")
                        .font(.headline)
                    ForEach(Language.allCases) { lang in
                        if let t = word.translation(for: lang) {
                            HStack(alignment: .top, spacing: 12) {
                                Text(lang.flag).font(.title3)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(t.word).font(.subheadline).bold()
                                    if let p = t.pronunciation {
                                        Text(p).font(.caption).foregroundColor(.secondary)
                                    }
                                }
                            }
                            .padding(12)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(10)
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle(word.translation(for: .korean)?.word ?? "")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: onFavorite) {
                    Image(systemName: isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(isFavorite ? .red : .gray)
                }
            }
        }
    }

    @ViewBuilder
    private func translationSection(_ t: Translation) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 6) {
                Text(t.word)
                    .font(.largeTitle).bold()
                if let p = t.pronunciation {
                    Text(p)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Text(word.category.displayName)
                    .font(.caption).bold()
                    .padding(.horizontal, 10).padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.15))
                    .foregroundColor(.accentColor)
                    .cornerRadius(8)
            }

            Divider()

            VStack(alignment: .leading, spacing: 8) {
                Text("정의")
                    .font(.headline)
                Text(t.definition)
                    .font(.body)
                    .foregroundColor(.secondary)
            }

            if !t.examples.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("예문")
                        .font(.headline)
                    ForEach(Array(t.examples.enumerated()), id: \.offset) { _, example in
                        HStack(alignment: .top, spacing: 8) {
                            Circle()
                                .fill(Color.accentColor)
                                .frame(width: 6, height: 6)
                                .padding(.top, 7)
                            Text(example)
                                .font(.body)
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.06), radius: 6, x: 0, y: 2)
    }
}
