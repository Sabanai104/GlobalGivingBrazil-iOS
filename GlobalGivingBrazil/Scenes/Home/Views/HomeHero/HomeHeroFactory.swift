//
//  HomeHeroFactory.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 19/12/26.
//

import CoreFoundation


enum HomeHeroFactory {
    static func make(
        topInset: CGFloat,
        route: @escaping (HomeRoute) -> Void
    ) -> HomeHeroView {
        let network = NetworkClient()
        let worker = HomeHeroWorker(network: network)
        let viewState = HomeHeroViewState()
        let viewModel = HomeHeroViewModel(worker: worker, homeHeroViewState: viewState)

        let view = HomeHeroView(
            topInset: topInset,
            route: route,
            viewModel: viewModel,
            viewState: viewState
        )

        return view
    }
}
