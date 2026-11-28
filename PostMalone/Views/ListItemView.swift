import Defaults
import SwiftUI

enum SelectionAppearance {
  case none
  case topConnection
  case bottomConnection
  case topBottomConnection

  func rect(cornerRadius: CGFloat) -> UnevenRoundedRectangle {
    var cornerRadii = RectangleCornerRadii()
    switch self {
    case .none:
      cornerRadii.topLeading = cornerRadius
      cornerRadii.topTrailing = cornerRadius
      cornerRadii.bottomLeading = cornerRadius
      cornerRadii.bottomTrailing = cornerRadius
    case .topConnection:
      cornerRadii.bottomLeading = cornerRadius
      cornerRadii.bottomTrailing = cornerRadius
    case .bottomConnection:
      cornerRadii.topLeading = cornerRadius
      cornerRadii.topTrailing = cornerRadius
    case .topBottomConnection:
      break
    }
    return UnevenRoundedRectangle(cornerRadii: cornerRadii, style: .continuous)
  }
}

struct ListItemView<Title: View, ID: Hashable>: View {
  var id: ID
  var selectionId: UUID
  var appIcon: ApplicationImage?
  var systemImage: String?
  var image: NSImage?
  var accessoryImage: NSImage?
  var attributedTitle: AttributedString?
  var shortcuts: [KeyShortcut]
  var isSelected: Bool
  var selectionIndex: Int?
  var help: LocalizedStringKey?
  var selectionAppearance: SelectionAppearance = .none
  // Complete description used when the row's visual content is hidden from accessibility.
  var accessibilityLabel: String = ""
  @ViewBuilder var title: () -> Title

  @Default(.showApplicationIcons) private var showIcons
  @Environment(AppState.self) private var appState
  @Environment(ModifierFlags.self) private var modifierFlags

  // Use the same selection number for the visible badge and accessibility value.
  private var displaySelectionIndex: String? {
    selectionIndex.map { "\($0 + 1)" }
  }

  var body: some View {
    HStack(spacing: 0) {
      if showIcons, let appIcon {
        VStack {
          Spacer(minLength: 0)
          AppImageView(appImage: appIcon, size: NSSize(width: 16, height: 16))
          Spacer(minLength: 0)
        }
        .padding(.leading, 6)
        .padding(.vertical, 4)
      } else if let systemImage {
        Image(systemName: systemImage)
          .font(.system(size: 12, weight: .medium))
          .frame(width: 16, alignment: .center)
          .foregroundStyle(isSelected ? Color.white.opacity(0.9) : .secondary)
          .padding(.leading, 8)
          .accessibilityHidden(true)
      }

      Spacer()
        .frame(width: (showIcons && appIcon != nil) || systemImage != nil ? 6 : 10)

      if let accessoryImage {
        Image(nsImage: accessoryImage)
          .accessibilityIdentifier("copy-history-item")
          .accessibilityHidden(true)
          .padding(.trailing, 6)
          .padding(.vertical, 4)
      }

      if let image {
        Image(nsImage: image)
          .clipShape(.rect(cornerRadius: 4, style: .continuous))
          .overlay(
            RoundedRectangle(cornerRadius: 4, style: .continuous)
              .strokeBorder(Color.primary.opacity(0.1), lineWidth: 0.5)
          )
          .accessibilityIdentifier("copy-history-item")
          .accessibilityHidden(true)
          .padding(.trailing, 6)
          .padding(.vertical, 4)
      } else {
        ListItemTitleView(attributedTitle: attributedTitle, title: title)
          .accessibilityHidden(true)
          .padding(.trailing, 6)
      }

      Spacer()

      HStack(spacing: 6) {
        if let displaySelectionIndex {
          Text(displaySelectionIndex)
            .font(.system(size: 10, weight: .semibold, design: .rounded))
            .frame(minWidth: 14, alignment: .center)
            .padding(.horizontal, 4)
            .padding(.vertical, 2)
            .background(
              Color.secondary.opacity(isSelected ? 0.5 : 0.8),
              in: Capsule()
            )
            .foregroundStyle(Color.white)
            .accessibilityHidden(true)
        }

        if !shortcuts.isEmpty {
          ZStack(alignment: .trailing) {
            ForEach(shortcuts) { shortcut in
              let visible = shortcut.isVisible(shortcuts, modifierFlags.flags)
              KeyboardShortcutView(shortcut: shortcut, isSelected: isSelected)
                .opacity(visible ? 1 : 0)
                .accessibilityHidden(true)
                .frame(width: visible ? nil : 0)
            }
          }
        }
      }
      .padding(.trailing, 8)
    }
    .frame(minHeight: Popup.itemHeight)
    .id(id)
    .frame(maxWidth: .infinity, alignment: .leading)
    .foregroundStyle(isSelected ? Color.white : .primary)
    // macOS 26 broke hovering if no background is present.
    // The slight opcaity white background is a workaround
    .background {
      if isSelected {
        selectionAppearance.rect(cornerRadius: Popup.cornerRadius)
          .fill(PostyTheme.selectionGradient)
      } else {
        selectionAppearance.rect(cornerRadius: Popup.cornerRadius)
          .fill(Color.white.opacity(0.001))
      }
    }
    .overlay(
      selectionAppearance.rect(cornerRadius: Popup.cornerRadius)
        .strokeBorder(PostyTheme.warmRim.opacity(isSelected ? 0.35 : 0), lineWidth: 0.75)
    )
    .accessibilityElement(children: .ignore)
    .accessibilityLabel(Text(accessibilityLabel))
    .accessibilityAddTraits(isSelected ? .isSelected : [])
    .accessibilityValue(Text(displaySelectionIndex ?? ""))
    .hoverSelectionId(selectionId)
    .help(help ?? "")
  }
}
