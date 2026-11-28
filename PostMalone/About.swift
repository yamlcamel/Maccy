import Cocoa

class About {
  private var credits: NSMutableAttributedString {
    let string = NSMutableAttributedString(
      string: "Always Tired, Never Missing a Clip.\n\nLocal clipboard manager (MIT License, forked from Maccy).",
      attributes: [NSAttributedString.Key.foregroundColor: NSColor.labelColor]
    )
    string.setAlignment(.center, range: NSRange(location: 0, length: string.length))
    return string
  }

  @objc
  func openAbout(_ sender: NSMenuItem?) {
    NSApp.activate(ignoringOtherApps: true)
    NSApp.orderFrontStandardAboutPanel(options: [NSApplication.AboutPanelOptionKey.credits: credits])
  }
}
