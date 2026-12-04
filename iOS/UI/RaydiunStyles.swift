import SwiftUI
import UIKit

enum PhonePalette {
    static let canvas = adaptive(0xF0F3EF, 0x0D1F19)
    static let glow = adaptive(0xB8DBCC, 0x204638)
    static let surface = adaptive(0xFDFEFD, 0x13251F)
    static let line = adaptive(0xDCE4DE, 0x263B33)
    static let ink = adaptive(0x12231D, 0xFCFFFD)
    static let muted = adaptive(0x52625A, 0xABC6BA)
    static let action = adaptive(0x1D493D, 0x94D6BF)
    static let onAction = adaptive(0xFFFFFF, 0x0D211A)
    static let brandMark = adaptive(0x1D493D, 0xFCFFFD)
    static let quietFill = adaptive(0xE2E9E3, 0x1C2C26)
    static let badge = adaptive(0xE4EFE9, 0x19382F)

    private static func adaptive(_ light: UInt32, _ dark: UInt32) -> Color {
        Color(uiColor: UIColor { traits in
            let hex = traits.userInterfaceStyle == .dark ? dark : light
            return UIColor(red: CGFloat((hex >> 16) & 255) / 255,
                           green: CGFloat((hex >> 8) & 255) / 255,
                           blue: CGFloat(hex & 255) / 255, alpha: 1)
        })
    }
}

struct RaydiunPrimaryButton: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.weight(.semibold))
            .textCase(.uppercase)
            .tracking(1.6)
            .multilineTextAlignment(.center)
            .foregroundStyle(PhonePalette.onAction)
            .padding(.horizontal, 18)
            .padding(.vertical, 15)
            .frame(maxWidth: .infinity, minHeight: 56)
            .background(PhonePalette.action, in: Capsule())
            .contentShape(Rectangle())
            .accessibilityActivationPoint(.center)
            .shadow(color: .black.opacity(configuration.isPressed ? 0.08 : 0.18), radius: 12, y: 7)
            .opacity(isEnabled ? (configuration.isPressed ? 0.82 : 1) : 0.45)
    }
}

extension View {
    func raydiunCard(radius: CGFloat = 22) -> some View {
        background(PhonePalette.surface, in: RoundedRectangle(cornerRadius: radius))
            .clipShape(RoundedRectangle(cornerRadius: radius))
            .overlay { RoundedRectangle(cornerRadius: radius).strokeBorder(PhonePalette.line) }
            .foregroundStyle(PhonePalette.ink)
    }

    func raydiunScreen() -> some View {
        scrollContentBackground(.hidden)
            .background(PhonePalette.canvas.ignoresSafeArea())
            .foregroundStyle(PhonePalette.ink)
            .toolbarBackground(PhonePalette.canvas, for: .navigationBar)
            .tint(PhonePalette.action)
    }
}
