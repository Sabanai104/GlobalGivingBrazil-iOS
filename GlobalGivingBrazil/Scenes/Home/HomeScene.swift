//
//  HomeScene.swift
//  GlobalGivingBrazil
//

import Foundation

/// Monta o ciclo VIP da Home e mantém seus componentes vivos.
final class HomeScene {
    let store: HomeViewStore
    let interactor: HomeInteracting
    let router: HomeRouting

    // Os componentes da cena usam `nonisolated deinit` porque o deinit isolado no
    // MainActor (isolamento padrão do projeto) aborta no runtime do iOS 26.2.
    nonisolated deinit {}

    init(
        worker: HomeWorkerProtocol = HomeStaticWorker(),
        selectTab: @escaping (MainTab) -> Void = { _ in }
    ) {
        self.store = HomeViewStore()

        let presenter = HomePresenter(store: store)
        self.interactor = HomeInteractor(
            presenter: presenter,
            worker: worker
        )

        self.router = HomeRouter(selectTab: selectTab)
    }
}
