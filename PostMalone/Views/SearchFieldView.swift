import SwiftUI

struct SearchFieldView: View {
  var placeholder: LocalizedStringKey
  @Binding var query: String

  @Environment(AppState.self) private var appState

  var body: some View {
    HStack(spacing: 6) {
      Image(systemName: "magnifyingglass")
        .font(.system(size: 12, weight: .medium))
        .foregroundStyle(query.isEmpty ? AnyShapeStyle(.secondary) : AnyShapeStyle(PostyTheme.gold))
        .accessibilityHidden(true)

      TextField(placeholder, text: $query)
        .disableAutocorrection(true)
        .lineLimit(1)
        .textFieldStyle(.plain)
        .font(.system(size: 13))
        .onSubmit {
          appState.select(flags: .currentModifierFlags)
        }

      if !query.isEmpty {
        Button {
          query = ""
        } label: {
          Image(systemName: "xmark.circle.fill")
            .font(.system(size: 12))
            .foregroundStyle(.secondary)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text("search_clear_accessibility_label"))
        .transition(.opacity.combined(with: .scale(scale: 0.85)))
      }
    }
    .padding(.horizontal, 8)
    .frame(height: 28)
    .background(
      RoundedRectangle(cornerRadius: Popup.cornerRadius, style: .continuous)
        .fill(Color.primary.opacity(0.06))
    )
    .overlay(
      RoundedRectangle(cornerRadius: Popup.cornerRadius, style: .continuous)
        .strokeBorder(
          query.isEmpty ? Color.primary.opacity(0.1) : PostyTheme.gold.opacity(0.55),
          lineWidth: query.isEmpty ? 0.5 : 1
        )
    )
    .animation(.easeOut(duration: 0.12), value: query.isEmpty)
  }
}

#Preview {
  return List {
    SearchFieldView(placeholder: "search_placeholder", query: .constant(""))
    SearchFieldView(placeholder: "search_placeholder", query: .constant("search"))
  }
  .frame(width: 300)
  .environment(\.locale, .init(identifier: "en"))
}
