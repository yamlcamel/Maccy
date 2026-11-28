import AppKit
import Defaults

enum MenuIcon: String, CaseIterable, Identifiable, Defaults.Serializable {
  case postMalone
  case clipboard
  case scissors
  case paperclip

  var id: Self { self }

  var image: NSImage {
    let img: NSImage
    switch self {
    case .postMalone:
      img = NSImage(named: .postMaloneStatusBar)!
    case .clipboard:
      img = NSImage(named: .clipboard)!
    case .scissors:
      img = NSImage(named: .scissors)!
    case .paperclip:
      img = NSImage(named: .paperclip)!
    }
    img.isTemplate = true
    return img
  }
}
