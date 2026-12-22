//
//  BrandColors.swift
//  GlobalGivingBrazil
//

import SwiftUI

extension Color {
    // MARK: Guia de estilo

    static let brandSlate = Color(hex: 0x32404E)
    static let brandTeal = Color(hex: 0x457389)
    static let brandOrange = Color(hex: 0xF08B1D)
    static let brandLime = Color(hex: 0xB2BB1E)
    static let brandSlateDark = Color(hex: 0x293541)
    static let brandTealLight = Color(hex: 0x80A1B6)
    static let brandYellow = Color(hex: 0xFFD200)
    static let brandPlum = Color(hex: 0x683043)
    static let brandGray = Color(hex: 0xC4C7CA)
    static let brandMist = Color(hex: 0xEBEEEE)
    static let brandSand = Color(hex: 0xE7E5E1)

    // MARK: Tons neutros usados na tela, mas ausentes do guia de estilo

    static let screenBackground = Color(hex: 0xF4F6F7)
    static let textSecondary = Color(hex: 0x3E4B59)
    static let textTertiary = Color(hex: 0x8B96A0)
    static let textOnSlate = Color(hex: 0xCFD6DC)
    /// Laranja mais escuro do item selecionado na barra de navegação.
    static let brandOrangeDark = Color(hex: 0xE37F1C)

    // MARK: Skeleton (estado de carregamento)

    static let skeletonSilver = Color(hex: 0xB9C3CC)
    static let skeletonSilverLight = Color(hex: 0xCDD5DB)
    static let skeletonSilverDark = Color(hex: 0xAEB9C3)
    /// Blocos de imagem do skeleton.
    static let skeletonBlock = Color(hex: 0xC9D0D6)
    /// Linhas de texto do skeleton sobre fundo claro.
    static let skeletonLine = Color(hex: 0xE3E7EA)

    private init(hex: UInt32) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }
}
