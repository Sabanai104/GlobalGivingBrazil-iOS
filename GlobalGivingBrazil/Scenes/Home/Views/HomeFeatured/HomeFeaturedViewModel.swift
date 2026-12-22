//
//  HomeFeaturedViewModel.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 21/12/26.
//

protocol HomeFeaturedViewModelling {
    func fetchHomeFeatured() async
}

final class HomeFeaturedViewModel: HomeFeaturedViewModelling {
    private let worker: HomeFeaturedWorkerProtocol
    private let viewState: HomeFeaturedViewState
    
    init(
        worker: HomeFeaturedWorkerProtocol,
        viewState: HomeFeaturedViewState
    ) {
        self.worker = worker
        self.viewState = viewState
    }

    func fetchHomeFeatured() async {
        let response = await worker.fetchHero()
        
        guard let response else {
            presentFailure()
            return
        }
        
        let projects = getBySecondProject(response: response)
        presentSuccess(projects: projects)
    }
}

extension HomeFeaturedViewModel {
    private func getBySecondProject(response: HomeHeroResponse) -> [HomeHeroResponse.Project] {
        
        let projects = response.projects?.project
        
        guard let projects else { return [] }

        
        if projects.isEmpty {
            return []
        }

        let newProjects = Array(projects.dropFirst())

        return newProjects
    }
}

extension HomeFeaturedViewModel {
    @MainActor
    private func presentSuccess(projects: [HomeHeroResponse.Project]) {
        viewState.state = .success(projects: projects)
    }

    @MainActor
    private func presentFailure() {
        viewState.state = .failure
    }

    @MainActor
    private func presentLoading() {
        viewState.state = .loading
    }
}
