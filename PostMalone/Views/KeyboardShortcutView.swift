import SwiftUI

struct KeyboardShortcutView: View {
  var shortcut: KeyShortcut?
  var isSelected: Bool = false

  var modifiers: String {
    if var shortcut = shortcut?.description {
      _ = shortcut.popLast()
      return shortcut
    }
    return ""
  }

  var character: String {
    return shortcut?.description.last?.description ?? ""
  }

  var body: some View {
    HStack(spacing: 1) {
      ForEach(Array(modifiers.unicodeScalars), id: \.self) { scalar in
        Text(String(scalar))
      }
      Text(character)
    }
    .font(.system(size: 11, weight: .medium, design: .rounded))
    .lineLimit(1)
    .padding(.horizontal, 5)
    .padding(.vertical, 1.5)
    .background(
      RoundedRectangle(cornerRadius: 4, style: .continuous)
        .fill(isSelected ? Color.white.opacity(0.2) : Color.primary.opacity(0.06))
    )
    .overlay(
      RoundedRectangle(cornerRadius: 4, style: .continuous)
        .strokeBorder(isSelected ? Color.white.opacity(0.25) : Color.primary.opacity(0.1), lineWidth: 0.5)
    )
    .foregroundStyle(isSelected ? Color.white.opacity(0.95) : .secondary)
    .opacity(character.isEmpty ? 0 : 1)
  }
}

#Preview {
  List {
    KeyboardShortcutView(shortcut: KeyShortcut(key: .a, modifierFlags: [.command]))
    KeyboardShortcutView(shortcut: KeyShortcut(key: .w))
    KeyboardShortcutView(shortcut: KeyShortcut(key: .one, modifierFlags: [.command]))
    KeyboardShortcutView(shortcut: KeyShortcut(key: .two, modifierFlags: [.command]), isSelected: true)
    KeyboardShortcutView()

    KeyboardShortcutView(shortcut: KeyShortcut(key: .delete, modifierFlags: [.command, .option, .control, .shift]))
    KeyboardShortcutView(shortcut: KeyShortcut(key: .c, modifierFlags: [.command, .option]))
  }
}
