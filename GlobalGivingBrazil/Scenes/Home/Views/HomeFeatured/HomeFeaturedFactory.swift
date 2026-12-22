//
//  HomeFeaturedFactory.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 21/12/26.
//

enum HomeFeaturedFactory {
    static func make(route: @escaping (HomeRoute) -> Void) -> HomeFeaturedView {
        let network = NetworkClient()
        let worker = HomeFeaturedWorker(network: network)
        let viewState = HomeFeaturedViewState()
        let viewModel = HomeFeaturedViewModel(
            worker: worker,
            viewState: viewState
        )

        let view = HomeFeaturedView(
            route: route,
            viewModel: viewModel,
            viewState: { viewState }
        )

        return view
    }
}
