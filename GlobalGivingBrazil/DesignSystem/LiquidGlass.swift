//
//  LiquidGlass.swift
//  GlobalGivingBrazil
//

import SwiftUI

/// Variantes de Liquid Glass usadas no app.
enum GlassSurface {
    /// Controles sobre fundos claros (chips).
    case regular
    /// Controles sobre fotos (botões circulares, ações secundárias).
    case clear
    /// Painéis e campos sobre fotos, escurecidos para manter o texto branco legível.
    case dimmed
    /// Ação principal.
    case accent
    /// Item selecionado.
    case selected

    fileprivate var tint: Color? {
        switch self {
        case .regular: nil
        case .clear: .brandSlateDark.opacity(0.2)
        case .dimmed: .brandSlateDark.opacity(0.45)
        case .accent: .brandOrange.opacity(0.85)
        case .selected: .brandSlate
        }
    }
}

extension View {
    /// Ponto único de aplicação do Liquid Glass.
    @ViewBuilder
    func glassSurface(
        _ surface: GlassSurface,
        in shape: some Shape = .capsule,
        interactive: Bool = false
    ) -> some View {
        #if os(visionOS)
        // `glassEffect` não existe no visionOS.
        background(surface.tint ?? .clear, in: shape)
            .background(.ultraThinMaterial, in: shape)
        #else
        switch surface {
        case .clear, .dimmed:
            glassEffect(.clear.tint(surface.tint).interactive(interactive), in: shape)
        case .accent:
            // A cor vai sobre o vidro, e não no tint, para o laranja da marca não
            // escurecer conforme o conteúdo que passa por trás.
            background(surface.tint ?? .clear, in: shape)
                .glassEffect(.regular.interactive(interactive), in: shape)
        case .regular, .selected:
            glassEffect(.regular.tint(surface.tint).interactive(interactive), in: shape)
        }
        #endif
    }
}

/// Botão em cápsula de vidro com texto em caixa-alta.
struct GlassButtonStyle: ButtonStyle {
    var surface: GlassSurface = .accent
    var fontSize: CGFloat = 13
    var height: CGFloat = 40
    var horizontalPadding: CGFloat = 22

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.openSans(fontSize, .openSansBold, relativeTo: .callout))
            .tracking(fontSize * 0.06)
            .textCase(.uppercase)
            .foregroundStyle(.white)
            .lineLimit(1)
            .padding(.horizontal, horizontalPadding)
            .frame(minHeight: height)
            .contentShape(.capsule)
            .glassSurface(surface, interactive: true)
    }
}
