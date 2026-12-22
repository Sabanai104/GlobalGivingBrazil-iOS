//
//  Skeleton.swift
//  GlobalGivingBrazil
//

import SwiftUI

/// Faixa de brilho que atravessa o skeleton da esquerda para a direita.
struct SkeletonShine: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isAnimating = false

    var body: some View {
        // Com Reduzir Movimento ligado, a faixa fica parada no centro, como no design.
        // 0.75 da largura é o suficiente para ela sair inteira da tela.
        let offset = reduceMotion ? 0 : (isAnimating ? 0.75 : -0.75)

        LinearGradient(
            stops: [
                .init(color: .white.opacity(0), location: 0.37),
                .init(color: .white.opacity(0.35), location: 0.5),
                .init(color: .white.opacity(0), location: 0.63)
            ],
            startPoint: UnitPoint(x: -0.08, y: 0.43),
            endPoint: UnitPoint(x: 1.08, y: 0.57)
        )
        .visualEffect { content, proxy in
            content.offset(x: proxy.size.width * offset)
        }
        .animation(
            reduceMotion ? nil : .linear(duration: 1.6).repeatForever(autoreverses: false),
            value: isAnimating
        )
        .onAppear { isAnimating = true }
    }
}

/// Barra arredondada que ocupa o lugar de um texto enquanto o conteúdo carrega.
struct SkeletonBar: View {
    let width: CGFloat
    let height: CGFloat
    var color: Color = .skeletonLine

    var body: some View {
        Capsule()
            .fill(color)
            .frame(maxWidth: width)
            .frame(height: height)
    }
}

extension View {
    /// Passa o `SkeletonShine` apenas sobre as formas da view.
    func skeletonShimmer() -> some View {
        overlay {
            SkeletonShine()
                .mask { self }
                .allowsHitTesting(false)
        }
    }
}
