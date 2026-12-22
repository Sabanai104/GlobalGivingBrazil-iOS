//
//  HomeHeroWorker.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 19/12/26.
//

protocol HomeHeroWorkerProtocol {
    func fetchHero() async -> HomeHeroResponse?
}

final class HomeHeroWorker: HomeHeroWorkerProtocol {
    let network: NetworkClientProtocol
    
    init(network: NetworkClientProtocol) {
        self.network = network
    }

    func fetchHero() async ->  HomeHeroResponse? {
        do {
            let response = try await network.request("/featured/projects", responseType: HomeHeroResponse.self)
            return response
        } catch {
            return nil
        }
    }
}
