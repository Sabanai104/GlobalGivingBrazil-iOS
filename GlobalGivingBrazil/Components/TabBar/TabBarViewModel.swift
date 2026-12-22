//
//  TabBarViewModel.swift
//  GlobalGivingBrazil
//

import Observation

/// Estado da barra de navegação: quais itens existem e qual está selecionado.
@Observable
final class TabBarViewModel {
    let items: [TabBarModel]
    private(set) var selection: MainTab

    init(items: [TabBarModel] = TabBarModel.mainItems, selection: MainTab = .home) {
        self.items = items
        self.selection = selection
    }

    // O deinit isolado no MainActor aborta no runtime do iOS 26.2 (ver HomeScene).
    nonisolated deinit {}

    func select(_ tab: MainTab) {
        guard tab != selection, items.contains(where: { $0.tab == tab }) else { return }
        selection = tab
    }

    func isSelected(_ item: TabBarModel) -> Bool {
        item.tab == selection
    }
}
