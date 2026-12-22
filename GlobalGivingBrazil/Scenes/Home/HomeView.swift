//
//  HomeView.swift
//  GlobalGivingBrazil
//

import SwiftUI

struct HomeView: View {
    // Guardado em @State para que store e interactor continuem sendo o mesmo par
    // quando a view pai for reavaliada.
    @State private var scene: HomeScene
    @State private var isHeroUnderStatusBar = true

    init(scene: @autoclosure () -> HomeScene) {
        _scene = State(initialValue: scene())
    }

    var body: some View {
        GeometryReader { proxy in
            let topInset = proxy.safeAreaInsets.top

            ScrollView {
                if let content = scene.store.content {
                    sections(content, topInset: topInset)
                }
            }
            .ignoresSafeArea(edges: .top)
            .onScrollGeometryChange(for: Bool.self) { geometry in
                geometry.contentOffset.y < HomeHeroView.baseHeight
            } action: { _, isUnder in
                isHeroUnderStatusBar = isUnder
            }
            .overlay(alignment: .top) {
                // Mantém a status bar legível depois que a foto sai de trás dela.
                Rectangle()
                    .fill(.ultraThinMaterial)
                    .frame(height: topInset)
                    .ignoresSafeArea(edges: .top)
                    .opacity(isHeroUnderStatusBar ? 0 : 1)
                    .animation(.easeOut(duration: 0.2), value: isHeroUnderStatusBar)
                    .allowsHitTesting(false)
            }
        }
        .background(Color.screenBackground)
        // O design só tem tema claro; o esquema da janela muda apenas para
        // deixar a status bar branca enquanto a foto está atrás dela.
        .environment(\.colorScheme, .light)
        .preferredColorScheme(isHeroUnderStatusBar ? .dark : .light)
        .onAppear {
            if scene.store.content == nil {
                scene.interactor.load()
            }
        }
    }

    private func sections(_ content: Home.Load.ViewModel, topInset: CGFloat) -> some View {
        let route = scene.router.route(to:)

        return VStack(spacing: 0) {
            HomeHeroFactory.make(topInset: topInset, route: route)
            HomeCategoryChips(chips: scene.store.chips) { id in
                scene.interactor.selectCategory(.init(categoryID: id))
            }
            .padding(.top, -22)

            HomeFeaturedSection(projects: content.featuredProjects, route: route)
            HomeImpactSection(stats: content.stats)
            HomeStepsSection(steps: content.steps)
            HomeDisastersSection(main: content.mainDisaster, others: content.disasters, route: route)
            HomeNearlyFundedSection(projects: content.nearlyFundedProjects, route: route)
            HomeNewsSection(articles: content.articles, route: route)
            HomeGiftCardBanner(route: route)
                .padding(.top, 16)
            HomeNewsletterBanner(route: route)
                .padding(.top, 16)
            HomeTrustSection(seals: content.trustSeals)
            HomeFooter()
        }
        .padding(.bottom, 24)
    }
}

#Preview {
    HomeView(scene: HomeScene())
}
