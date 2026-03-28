import SwiftUI

// MARK: - Typography

enum Typography {

    // TODO: .system should be replaced with .enkel
}

// MARK: - Spacing

enum Spacing {
    // horizontal padding for main content
    static let horizontalPadding: CGFloat = 16

    // day strip horizontal spacing between items
    static let dayStripSpacing: CGFloat = 6

    // hour height in the time grid (~120pt between hour lines)
    static let hourHeight: CGFloat = 130

    // vertical gap between consecutive appointment cards
    static let cardVerticalGap: CGFloat = 7

    // card corner radius
    static let cardCornerRadius: CGFloat = 12

    // card internal padding
    static let cardPadding: CGFloat = 12
}
