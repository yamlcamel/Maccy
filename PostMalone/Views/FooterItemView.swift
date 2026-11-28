import SwiftUI

struct FooterItemView: View {
  @Bindable var item: FooterItem
  @Environment(AppState.self) private var appState

  private var systemImage: String? {
    switch item.title {
    case "clear":
      return "trash"
    case "clear_all":
      return "trash.fill"
    case "preferences":
      return "gearshape"
    case "about":
      return "info.circle"
    case "quit":
      return "power"
    default:
      return nil
    }
  }

  var body: some View {
    ConfirmationView(item: item) {
      ListItemView(
        id: item.id,
        selectionId: item.id,
        systemImage: systemImage,
        shortcuts: item.shortcuts,
        isSelected: item.isSelected,
        accessibilityLabel: NSLocalizedString(item.title, comment: "")
      ) {
        Text(LocalizedStringKey(item.title))
      }
    }
    .onHover { hovering in
      if hovering && appState.preview.state.isOpen {
        appState.preview.togglePreview()
      }
    }
  }
}
