//
//  BrandTypography.swift
//  GlobalGivingBrazil
//

import CoreText
import SwiftUI

enum BrandFont: String, CaseIterable {
    case aleoBold = "Aleo-Bold"
    case openSansRegular = "OpenSans-Regular"
    case openSansSemiBold = "OpenSans-SemiBold"
    case openSansBold = "OpenSans-Bold"
    case openSansExtraBold = "OpenSans-ExtraBold"

    /// Registra as fontes do bundle. Deve ser chamado uma vez, na inicialização do app.
    static func registerAll() {
        for font in allCases {
            guard let url = Bundle.main.url(forResource: font.rawValue, withExtension: "ttf") else {
                assertionFailure("Fonte ausente no bundle: \(font.rawValue)")
                continue
            }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}

extension Font {
    /// Títulos: Aleo Bold. Acompanha o Dynamic Type.
    static func aleo(_ size: CGFloat, relativeTo style: TextStyle = .title2) -> Font {
        .custom(BrandFont.aleoBold.rawValue, size: size, relativeTo: style)
    }

    /// Corpo, eyebrows e botões: Open Sans. Acompanha o Dynamic Type.
    static func openSans(
        _ size: CGFloat,
        _ font: BrandFont = .openSansRegular,
        relativeTo style: TextStyle = .body
    ) -> Font {
        .custom(font.rawValue, size: size, relativeTo: style)
    }
}

/// Rótulo em caixa-alta do guia de estilo (Open Sans Bold 11).
struct Eyebrow: View {
    let text: String
    var size: CGFloat = 11
    var color: Color = .brandTeal

    var body: some View {
        Text(text)
            .font(.openSans(size, .openSansBold, relativeTo: .caption))
            .tracking(size * 0.1)
            .textCase(.uppercase)
            .foregroundStyle(color)
    }
}
