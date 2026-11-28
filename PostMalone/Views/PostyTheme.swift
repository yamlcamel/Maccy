import SwiftUI

enum PostyTheme {
  static let gold = Color(red: 0.96, green: 0.72, blue: 0.18)
  static let amber = Color(red: 0.80, green: 0.49, blue: 0.08)
  static let warmRim = Color(red: 1.0, green: 0.84, blue: 0.42)

  static var selectionGradient: LinearGradient {
    LinearGradient(
      colors: [
        Color(red: 0.84, green: 0.56, blue: 0.11),
        Color(red: 0.71, green: 0.42, blue: 0.07)
      ],
      startPoint: .top,
      endPoint: .bottom
    )
  }
}
