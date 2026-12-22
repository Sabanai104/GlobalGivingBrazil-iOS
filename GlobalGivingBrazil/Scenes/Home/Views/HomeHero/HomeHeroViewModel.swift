//
//  HomeHeroViewModel.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 19/12/26.
//

import Foundation

protocol HomeHeroViewModelling {
    func fetchHomeHero() async
}

final class HomeHeroViewModel {
    private let worker: HomeHeroWorkerProtocol
    private let homeHeroViewState: HomeHeroViewState

    init(worker: HomeHeroWorkerProtocol, homeHeroViewState: HomeHeroViewState) {
        self.worker = worker
        self.homeHeroViewState = homeHeroViewState
    }
    
    func fetchHomeHero() async {
        let response = await worker.fetchHero()
        
        guard let response else {
            presentFailure()

            return
        }
        
        presentSuccess(response: response)
    }
    
    private func presentSuccess(response: HomeHeroResponse) {
        DispatchQueue.main.async {
            self.homeHeroViewState.state = .success(response: response)
        }
    }
    
    private func presentFailure() {
        DispatchQueue.main.async {
            self.homeHeroViewState.state = .failure
        }
    }

    private func presentLoading() {
        DispatchQueue.main.async {
            self.homeHeroViewState.state = .loading
        }
    }
}
