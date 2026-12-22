//
//  Components.swift
//  GlobalGivingBrazil
//

import SwiftUI

/// Foto que preenche o espaço recebido sem influenciar o layout.
/// Aceita tanto imagens do Assets quanto imagens remotas (URL).
struct FillImage: View {
    private enum Source {
        case asset(String)
        case remote(URL?)
    }

    private let source: Source

    /// Nome de uma imagem do Assets ou um link `http(s)://`.
    /// Links são carregados da rede automaticamente.
    init(name: String) {
        if let url = URL(string: name), let scheme = url.scheme?.lowercased(), ["http", "https"].contains(scheme) {
            source = .remote(url)
        } else {
            source = .asset(name)
        }
    }

    /// Imagem remota. Enquanto carrega ou se falhar, mostra um placeholder.
    init(url: URL?) {
        source = .remote(url)
    }

    var body: some View {
        Color.clear
            .overlay { image }
            .clipped()
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private var image: some View {
        switch source {
        case .asset(let name):
            Image(name)
                .resizable()
                .scaledToFill()
        case .remote(let url):
            AsyncImage(url: url, transaction: Transaction(animation: .easeOut(duration: 0.2))) { phase in
                if let image = phase.image {
                    image
                        .resizable()
                        .scaledToFill()
                } else {
                    Color.brandMist
                }
            }
        }
    }
}

struct FundingProgressBar: View {
    /// Fração arrecadada, de 0 a 1.
    let progress: Double

    var body: some View {
        Capsule()
            .fill(Color.brandMist)
            .overlay {
                GeometryReader { proxy in
                    Capsule()
                        .fill(Color.brandLime)
                        .frame(width: proxy.size.width * progress)
                }
            }
            .frame(height: 6)
            .accessibilityHidden(true)
    }
}

/// Cabeçalho de seção com link à direita.
struct SectionHeader: View {
    let title: String
    let linkTitle: String
    let action: () -> Void

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 4) {
            Text(title)
                .font(.aleo(22))
                .foregroundStyle(Color.brandSlate)
                .minimumScaleFactor(0.8)
                .accessibilityAddTraits(.isHeader)
            Spacer(minLength: 0)
            Button(action: action) {
                LinkLabel(text: linkTitle)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("\(linkTitle), \(title)")
        }
        .lineLimit(1)
        .padding(.top, 20)
        .padding(.horizontal, 20)
    }
}

/// Texto de link laranja com a seta do design.
struct LinkLabel: View {
    let text: String
    var size: CGFloat = 12

    var body: some View {
        Text("\(text) ›")
            .font(.openSans(size, .openSansBold, relativeTo: .caption))
            .tracking(size * 0.06)
            .textCase(.uppercase)
            .foregroundStyle(Color.brandOrange)
            .fixedSize()
            .contentShape(.rect)
    }
}

/// Eyebrow + título grande que abre um bloco de conteúdo.
struct SectionIntro: View {
    let eyebrow: String
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Eyebrow(text: eyebrow)
            Text(title)
                .font(.aleo(24))
                .foregroundStyle(Color.brandSlate)
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

extension View {
    /// Cartão branco com cantos arredondados e sombra suave.
    func cardSurface(cornerRadius: CGFloat = 20) -> some View {
        background(.white)
            .clipShape(.rect(cornerRadius: cornerRadius))
            .shadow(color: .brandSlateDark.opacity(0.1), radius: 5, y: 2)
    }
}
