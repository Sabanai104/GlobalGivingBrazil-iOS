//
//  HomeHeroView.swift
//  GlobalGivingBrazil
//

import SwiftUI

struct HomeHeroView: View {
    /// Altura da foto abaixo da status bar.
    static let baseHeight: CGFloat = 423

    let topInset: CGFloat
    let route: (HomeRoute) -> Void
    
    private let viewModel: HomeHeroViewModel
    @State var viewState: HomeHeroViewState
    
    init(
        topInset: CGFloat,
        route: @escaping (HomeRoute) -> Void,
        viewModel: HomeHeroViewModel,
        viewState: @autoclosure () -> HomeHeroViewState
    ) {
        self.topInset = topInset
        self.route = route
        self.viewModel = viewModel
        self._viewState = State(initialValue: viewState())
    }

    var body: some View {
        switch viewState.state {
        case .success(let response):
            let project = response.projects?.project?.first

            VStack(spacing: 12) {
                topBar
                searchField
                Spacer(minLength: 24)
                if let project {
                    highlightPanel(project: project)
                }
            }
            .padding(.top, topInset + 7)
            .padding(.horizontal, 20)
            .padding(.bottom, 56)
            .frame(minHeight: Self.baseHeight + topInset)
            .background {
                if let project {
                    photo(project: project)
                }
            }
        default:
            loading
                .task {
                    await viewModel.fetchHomeHero()
                }
        }
    }

    private func photo(project: HomeHeroResponse.Project) -> some View {
        FillImage(name: project.image?.imagelink?[3].url ?? "")
            .overlay {
                LinearGradient(
                    stops: [
                        .init(color: .brandSlateDark.opacity(0.45), location: 0),
                        .init(color: .brandSlateDark.opacity(0), location: 0.3),
                        .init(color: .brandSlateDark.opacity(0), location: 0.5),
                        .init(color: .brandSlateDark.opacity(0.85), location: 1)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            }
            // Estica a foto no overscroll em vez de revelar o fundo.
            .visualEffect { content, proxy in
                let pull = max(0, proxy.frame(in: .scrollView).minY)
                return content.scaleEffect(1 + pull / max(proxy.size.height, 1), anchor: .bottom)
            }
    }

    private var topBar: some View {
        HStack {
            Image("logo-header")
                .resizable()
                .scaledToFit()
                .frame(height: 26)
                .accessibilityLabel("GlobalGiving")
            Spacer()
            HStack(spacing: 8) {
                iconButton("icon-bell", label: "Notificações", destination: .notifications)
                iconButton("icon-cart", label: "Carrinho", destination: .cart)
            }
        }
    }

    private func iconButton(_ icon: String, label: String, destination: HomeRoute) -> some View {
        Button {
            route(destination)
        } label: {
            Image(icon)
                .foregroundStyle(.white)
                .frame(width: 44, height: 44)
                .contentShape(.circle)
                .glassSurface(.clear, in: .circle, interactive: true)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }

    private var searchField: some View {
        Button {
            route(.search)
        } label: {
            HStack(spacing: 10) {
                Image("icon-search")
                Text("Buscar projetos, causas ou países")
                    .font(.openSans(14))
                    .lineLimit(1)
                Spacer(minLength: 0)
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 18)
            .frame(minHeight: 48)
            .contentShape(.capsule)
            .glassSurface(.dimmed, interactive: true)
        }
        .buttonStyle(.plain)
    }

    private func highlightPanel(project: HomeHeroResponse.Project) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Eyebrow(
                text: "\(project.country ?? "") - \(project.themeName ?? "")"
                , color: .white
            )
            Text(project.title ?? "")
                .font(.aleo(24))
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
            HStack(spacing: 12) {
                Button("Doar agora") { route(.donate(id: project.id ?? 0)) }
                    .buttonStyle(GlassButtonStyle())
                Text("\(Text("US$ 412 mil").font(.openSans(12, .openSansBold))) arrecadados")
                    .font(.openSans(12))
                    .opacity(0.9)
            }
            .padding(.top, 8)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 18)
        .padding(.vertical, 16)
        .glassSurface(.dimmed, in: .rect(cornerRadius: 24))
    }
}

extension HomeHeroView {
    var loading: some View {
        VStack(spacing: 12) {
            topBar
            searchField
            Spacer(minLength: 24)
            loadingPanel
        }
        .padding(.top, topInset + 7)
        .padding(.horizontal, 20)
        .padding(.bottom, 56)
        .frame(minHeight: Self.baseHeight + topInset)
        .background { loadingBackground }
    }

    /// Ocupa o lugar do `highlightPanel` enquanto o destaque não chega.
    private var loadingPanel: some View {
        VStack(alignment: .leading, spacing: 0) {
            skeletonBar(.white.opacity(0.45), width: 120, height: 10)
            skeletonBar(.white.opacity(0.55), width: 250, height: 20)
                .padding(.top, 12)
            skeletonBar(.white.opacity(0.55), width: 170, height: 20)
                .padding(.top, 8)
            HStack(spacing: 12) {
                skeletonBar(.brandOrange.opacity(0.45), width: 130, height: 40)
                skeletonBar(.white.opacity(0.4), width: 110, height: 10)
            }
            .padding(.top, 16)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 18)
        .padding(.vertical, 16)
        .glassSurface(.dimmed, in: .rect(cornerRadius: 24))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Carregando destaque")
    }

    /// Substitui a foto: gradiente prateado com uma faixa de brilho.
    private var loadingBackground: some View {
        LinearGradient(
            stops: [
                .init(color: .skeletonSilver, location: 0.08),
                .init(color: .skeletonSilverLight, location: 0.46),
                .init(color: .skeletonSilverDark, location: 0.92)
            ],
            startPoint: UnitPoint(x: 0.2, y: -0.07),
            endPoint: UnitPoint(x: 0.8, y: 1.07)
        )
        .overlay { SkeletonShine() }
        .clipped()
        // Mesmo comportamento da foto no overscroll.
        .visualEffect { content, proxy in
            let pull = max(0, proxy.frame(in: .scrollView).minY)
            return content.scaleEffect(1 + pull / max(proxy.size.height, 1), anchor: .bottom)
        }
    }

    private func skeletonBar(_ color: Color, width: CGFloat, height: CGFloat) -> some View {
        Capsule()
            .fill(color)
            .frame(maxWidth: width)
            .frame(height: height)
    }
}

/// Faixa de brilho que atravessa o fundo do skeleton da esquerda para a direita.
private struct SkeletonShine: View {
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

struct HomeCategoryChips: View {
    let chips: [Home.SelectCategory.ViewModel.Chip]
    let select: (String) -> Void

    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 8) {
                ForEach(chips) { chip in
                    Button {
                        withAnimation(.snappy) { select(chip.id) }
                    } label: {
                        Text(chip.name)
                            .font(.openSans(13, .openSansSemiBold, relativeTo: .callout))
                            .foregroundStyle(chip.isSelected ? .white : Color.brandSlate)
                            .padding(.horizontal, 14)
                            .frame(minHeight: 38)
                            .contentShape(.capsule)
                            .glassSurface(chip.isSelected ? .selected : .regular, interactive: true)
                    }
                    .buttonStyle(.plain)
                    .accessibilityAddTraits(chip.isSelected ? .isSelected : [])
                }
            }
            .padding(.horizontal, 20)
        }
        .scrollIndicators(.hidden)
        .scrollClipDisabled()
    }
}
