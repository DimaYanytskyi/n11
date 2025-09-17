
import Foundation
import SwiftUI

enum AppFontStyle {
    case regular
    case bold
    case medium
    case black
    case semiBold
}

extension View {
    func appFont(size: CGFloat, style: AppFontStyle) -> some View {
        let baseName = "Gilroy"
        
        let fontName: String
        switch style {
        case .regular:
            fontName = "\(baseName)-Regular"
        case .bold:
            fontName = "\(baseName)-Bold"
        case .medium:
            fontName = "\(baseName)-Medium"
        case .black:
            fontName = "\(baseName)-Black"
        case .semiBold:
            fontName = "\(baseName)-SemiBold"
        }
        
        return self.font(.custom(fontName, size: size))
    }
}

extension Color {
    init(r: Int, g: Int, b: Int, a: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double(r) / 255.0,
            green: Double(g) / 255.0,
            blue: Double(b) / 255.0,
            opacity: a
        )
    }
}
