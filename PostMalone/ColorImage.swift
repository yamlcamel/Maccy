import AppKit

class ColorImage {
  static func from(_ colorHex: String) -> NSImage? {
    guard let color = parseHexColor(colorHex) else {
      return nil
    }

    let size = NSSize(width: 13, height: 13)
    let image = NSImage(size: size)
    image.lockFocus()
    let rect = NSRect(origin: .zero, size: size).insetBy(dx: 0.5, dy: 0.5)
    let path = NSBezierPath(roundedRect: rect, xRadius: 3.5, yRadius: 3.5)
    color.setFill()
    path.fill()
    NSColor.labelColor.withAlphaComponent(0.2).setStroke()
    path.lineWidth = 1.0
    path.stroke()
    image.unlockFocus()

    return image
  }

  private static func parseHexColor(_ hexString: String) -> NSColor? {
    let hex = hexString.hasPrefix("#") ? String(hexString.dropFirst()) : hexString
    guard hex.allSatisfy(\.isHexDigit) else {
      return nil
    }

    let expanded: String
    switch hex.count {
    case 3, 4:
      expanded = hex.map { "\($0)\($0)" }.joined()
    case 6, 8:
      expanded = hex
    default:
      return nil
    }

    var value: UInt64 = 0
    guard Scanner(string: expanded).scanHexInt64(&value) else {
      return nil
    }

    let r, g, b, a: CGFloat
    if expanded.count == 6 {
      r = CGFloat((value & 0xFF0000) >> 16) / 255.0
      g = CGFloat((value & 0x00FF00) >> 8) / 255.0
      b = CGFloat(value & 0x0000FF) / 255.0
      a = 1.0
    } else {
      r = CGFloat((value & 0xFF000000) >> 24) / 255.0
      g = CGFloat((value & 0x00FF0000) >> 16) / 255.0
      b = CGFloat((value & 0x0000FF00) >> 8) / 255.0
      a = CGFloat(value & 0x000000FF) / 255.0
    }

    return NSColor(srgbRed: r, green: g, blue: b, alpha: a)
  }
}
