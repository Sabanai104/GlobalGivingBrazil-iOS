//
//  TabBarModel.swift
//  GlobalGivingBrazil
//

import Foundation

enum MainTab: Hashable, CaseIterable {
    case home, explore, favorites, gifts, account
}

/// Item exibido na barra de navegação.
struct TabBarModel: Identifiable, Equatable {
    var id: MainTab { tab }
    let tab: MainTab
    let title: String
    let iconName: String
}

extension TabBarModel {
    static let mainItems = [
        TabBarModel(tab: .home, title: "Início", iconName: "tab-home"),
        TabBarModel(tab: .explore, title: "Explorar", iconName: "tab-explore"),
        TabBarModel(tab: .favorites, title: "Favoritos", iconName: "tab-favorites"),
        TabBarModel(tab: .gifts, title: "Presentes", iconName: "tab-gifts"),
        TabBarModel(tab: .account, title: "Conta", iconName: "tab-account")
    ]
}
