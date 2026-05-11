import SwiftUI

struct WordCardView: View {
    let word: Word
    let displayLanguage: Language
    let isFavorite: Bool
    let onFavorite: () -> Void

    private var translation: Translation? { word.translation(for: displayLanguage) }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(translation?.word ?? "")
                        .font(.title2).bold()
                        .foregroundColor(.primary)
                    if let pron = translation?.pronunciation {
                        Text(pron)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    Button(action: onFavorite) {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(isFavorite ? .red : .gray)
                            .font(.title3)
                    }
                    .buttonStyle(.plain)
                    Text(word.category.displayName)
                        .font(.caption2).bold()
                        .padding(.horizontal, 8).padding(.vertical, 3)
                        .background(categoryColor.opacity(0.15))
                        .foregroundColor(categoryColor)
                        .cornerRadius(8)
                }
            }

            Text(translation?.definition ?? "")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(2)

            Divider()

            HStack(spacing: 12) {
                ForEach(Language.allCases) { lang in
                    if lang != displayLanguage, let t = word.translation(for: lang) {
                        HStack(spacing: 4) {
                            Text(lang.flag).font(.caption)
                            Text(t.word)
                                .font(.caption).bold()
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.07), radius: 8, x: 0, y: 2)
    }

    private var categoryColor: Color {
        switch word.category {
        case .noun: return .blue
        case .verb: return .green
        case .adjective: return .orange
        case .adverb: return .purple
        case .phrase: return .pink
        case .all: return .gray
        }
    }
}
