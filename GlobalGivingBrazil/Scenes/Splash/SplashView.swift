//
//  SplashView.swift
//  GlobalGivingBrazil
//

import SwiftUI

/// Abertura animada exibida sobre o app enquanto a Home carrega por baixo.
///
/// Sequência: as quatro peças do símbolo GlobalGiving chegam de direções
/// diferentes e se encaixam sobre um círculo de Liquid Glass; um anel se expande,
/// o nome aparece e `onFinish` é chamado para o app assumir.
struct SplashView: View {
    let onFinish: () -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var isAssembled = false
    @State private var isPulsing = false
    @State private var showsTitle = false
    @State private var isDrifting = false
    @State private var ringScale: CGFloat = 1
    @State private var ringOpacity: Double = 0

    var body: some View {
        ZStack {
            background

            VStack(spacing: 32) {
                emblem
                title
            }
        }
        .ignoresSafeArea()
        .environment(\.colorScheme, .dark)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("GlobalGiving")
        .task { await play() }
    }

    // MARK: - Fundo

    /// Gradiente da marca com duas luzes desfocadas que dão profundidade ao vidro.
    private var background: some View {
        LinearGradient(
            colors: [.brandSlate, .brandSlateDark],
            startPoint: .top,
            endPoint: .bottom
        )
        .overlay {
            ZStack {
                Circle()
                    .fill(Color.brandTeal.opacity(0.55))
                    .frame(width: 320)
                    .offset(x: isDrifting ? -70 : -120, y: isDrifting ? -170 : -230)
                Circle()
                    .fill(Color.brandOrange.opacity(0.3))
                    .frame(width: 260)
                    .offset(x: isDrifting ? 120 : 80, y: isDrifting ? 230 : 180)
            }
            .blur(radius: 90)
        }
    }

    // MARK: - Símbolo

    private var emblem: some View {
        ZStack {
            // Anel que se expande quando as peças se encaixam.
            Circle()
                .stroke(Color.brandOrange, lineWidth: 2)
                .frame(width: 156, height: 156)
                .scaleEffect(ringScale)
                .opacity(ringOpacity)

            Circle()
                .fill(.clear)
                .frame(width: 156, height: 156)
                .glassSurface(.clear, in: .circle)
                .scaleEffect(isAssembled ? 1 : 0.6)
                .opacity(isAssembled ? 1 : 0)
                .animation(reduceMotion ? nil : .spring(duration: 0.9, bounce: 0.3), value: isAssembled)

            ForEach(Array(Self.pieces.enumerated()), id: \.offset) { index, piece in
                PieceView(piece: piece, isAssembled: isAssembled)
                    .animation(
                        reduceMotion ? nil : .spring(duration: 0.85, bounce: 0.35).delay(Double(index) * 0.08),
                        value: isAssembled
                    )
            }
            .scaleEffect(isPulsing ? 1.1 : 1)
        }
    }

    // MARK: - Nome

    private var title: some View {
        VStack(spacing: 6) {
            Text("GlobalGiving")
                .font(.aleo(36, relativeTo: .largeTitle))
                .foregroundStyle(.white)
            Eyebrow(text: "Brasil", size: 12, color: .brandOrange)
        }
        .opacity(showsTitle ? 1 : 0)
        .offset(y: showsTitle ? 0 : 16)
        .blur(radius: showsTitle ? 0 : 8)
    }

    // MARK: - Linha do tempo

    private func play() async {
        guard !reduceMotion else {
            // Sem movimento: mostra tudo montado e segue para o app.
            isAssembled = true
            showsTitle = true
            try? await Task.sleep(for: .seconds(1.2))
            onFinish()
            return
        }

        withAnimation(.easeInOut(duration: 5).repeatForever(autoreverses: true)) {
            isDrifting = true
        }

        try? await Task.sleep(for: .milliseconds(150))
        isAssembled = true

        // Espera a última peça encaixar.
        try? await Task.sleep(for: .milliseconds(900))
        ringOpacity = 0.8
        withAnimation(.easeOut(duration: 1)) {
            ringScale = 2.6
            ringOpacity = 0
        }
        withAnimation(.spring(duration: 0.25, bounce: 0.5)) { isPulsing = true }

        try? await Task.sleep(for: .milliseconds(160))
        withAnimation(.spring(duration: 0.4, bounce: 0.4)) { isPulsing = false }
        withAnimation(.easeOut(duration: 0.6)) { showsTitle = true }

        try? await Task.sleep(for: .milliseconds(1100))
        onFinish()
    }
}

// MARK: - Peças do símbolo

private extension SplashView {
    struct Piece {
        let color: Color
        /// Direção da posição final em relação ao centro; também define de onde a peça chega.
        let direction: CGVector
    }

    /// Mesmas cores e disposição do símbolo do logo: uma grade 2×2 girada 45°.
    static let pieces: [Piece] = [
        Piece(color: .brandTealLight, direction: CGVector(dx: 0, dy: -1)),
        Piece(color: .brandOrange, direction: CGVector(dx: 1, dy: 0)),
        Piece(color: .brandYellow, direction: CGVector(dx: 0, dy: 1)),
        Piece(color: .brandLime, direction: CGVector(dx: -1, dy: 0))
    ]

    struct PieceView: View {
        static let side: CGFloat = 34
        /// Distância do centro: (lado + espaçamento de 4pt) / √2.
        static let spacing: CGFloat = 27
        static let entryDistance: CGFloat = 280

        let piece: Piece
        let isAssembled: Bool

        var body: some View {
            let distance = isAssembled ? Self.spacing : Self.entryDistance

            RoundedRectangle(cornerRadius: 9)
                .fill(piece.color.gradient)
                .frame(width: Self.side, height: Self.side)
                .shadow(color: .black.opacity(0.25), radius: 6, y: 3)
                .rotationEffect(.degrees(isAssembled ? 45 : -135))
                .scaleEffect(isAssembled ? 1 : 0.4)
                .offset(x: piece.direction.dx * distance, y: piece.direction.dy * distance)
                .opacity(isAssembled ? 1 : 0)
        }
    }
}

#Preview {
    SplashView {}
}
