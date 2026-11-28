import Defaults
import KeyboardShortcuts
import SwiftUI

struct ListHeaderView: View {
  @FocusState.Binding var searchFocused: Bool
  @Binding var searchQuery: String

  @Environment(AppState.self) private var appState
  @Environment(\.scenePhase) private var scenePhase

  @Default(.showTitle) private var showTitle

  var body: some View {
    HStack(spacing: 8) {
      if showTitle {
        HStack(spacing: 4) {
          Image(systemName: "sparkle")
            .font(.system(size: 10, weight: .bold))
            .foregroundStyle(PostyTheme.gold)
            .accessibilityHidden(true)

          Text("PostMalone")
            .font(.system(size: 12.5, weight: .semibold, design: .serif))
            .tracking(0.4)
            .foregroundStyle(.primary.opacity(0.85))
        }
        .padding(.leading, 4)
      }

      SearchFieldView(placeholder: "search_placeholder", query: $searchQuery)
        .focused($searchFocused)
        .frame(maxWidth: .infinity)
        .onChange(of: scenePhase) {
          if scenePhase == .background && !searchQuery.isEmpty {
            searchQuery = ""
          }
        }
        // Only reliable way to disable the cursor. allowsHitTesting() does not work
        .offset(y: appState.searchVisible ? 0 : -Popup.itemHeight)
    }
  }
}
