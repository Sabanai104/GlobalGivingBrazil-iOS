//
//  HomeFeaturedWorker.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 21/12/26.
//

protocol HomeFeaturedWorkerProtocol {
    func fetchHero() async -> HomeHeroResponse?
}

final class HomeFeaturedWorker: HomeFeaturedWorkerProtocol {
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
