//
//  MainTabView.swift
//  GlobalGivingBrazil
//

import SwiftUI

/// Navegação principal. O `TabView` preserva o estado de cada aba; no iOS a barra
/// nativa fica oculta e dá lugar à `TabBarView`.
struct MainTabView: View {
    @State private var tabBar = TabBarViewModel()

    var body: some View {
        TabView(selection: selection) {
            ForEach(tabBar.items) { item in
                Tab(item.title, image: item.iconName, value: item.tab) {
                    #if os(iOS)
                    screen(for: item)
                        .safeAreaInset(edge: .bottom, spacing: 0) {
                            Color.clear.frame(height: TabBarView.height + 12)
                        }
                        .toolbarVisibility(.hidden, for: .tabBar)
                    #else
                    screen(for: item)
                    #endif
                }
            }
        }
        .tint(.brandOrange)
        #if os(iOS)
        .overlay(alignment: .bottom) {
            TabBarFactory.make(tabBarViewModel: tabBar)
                .padding(.horizontal, 16)
                .padding(.bottom, 26)
                .frame(maxHeight: .infinity, alignment: .bottom)
                .ignoresSafeArea(edges: .bottom)
                .environment(\.colorScheme, .light)
        }
        #endif
    }

    private var selection: Binding<MainTab> {
        Binding(get: { tabBar.selection }, set: { tabBar.select($0) })
    }

    @ViewBuilder
    private func screen(for item: TabBarModel) -> some View {
        switch item.tab {
        case .home:
            HomeFactory.make(tabBar: tabBar)
        case .explore, .favorites, .gifts, .account:
            ComingSoonView(title: item.title, icon: item.iconName)
        }
    }
}

/// Conteúdo provisório das abas que ainda não foram implementadas.
private struct ComingSoonView: View {
    let title: String
    let icon: String

    var body: some View {
        ContentUnavailableView {
            Label {
                Text(title).font(.aleo(22))
            } icon: {
                Image(icon)
            }
        } description: {
            Text("Em breve").font(.openSans(14))
        }
        .foregroundStyle(Color.brandSlate)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.screenBackground)
        .preferredColorScheme(.light)
    }
}

#Preview {
    MainTabView()
}
