import SwiftUI

enum ClockedInTheme {
    static let background = Color(red: 0.95, green: 0.985, blue: 0.96)
    static let surface = Color.white
    static let primary = Color(red: 0.086, green: 0.722, blue: 0.357)
    static let secondary = Color(red: 0.47, green: 0.85, blue: 0.22)
    static let accent = Color(red: 0.86, green: 0.96, blue: 0.89)
    static let text = Color(red: 0.06, green: 0.15, blue: 0.14)
    static let mutedText = Color(red: 0.34, green: 0.43, blue: 0.40)
}

struct ClockedInCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(18)
            .background(ClockedInTheme.surface)
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .shadow(color: ClockedInTheme.primary.opacity(0.10), radius: 20, x: 0, y: 10)
    }
}

extension View {
    func clockedInCard() -> some View {
        modifier(ClockedInCardModifier())
    }
}
