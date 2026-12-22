//
//  HomeInteractor.swift
//  GlobalGivingBrazil
//

import Foundation

protocol HomeInteracting {
    func load()
    func selectCategory(_ request: Home.SelectCategory.Request)
}

final class HomeInteractor: HomeInteracting {
    private let presenter: HomePresentationLogic
    private let worker: HomeWorkerProtocol

    private var categories: [HomeContent.Category] = []
    private var selectedCategoryID: String?

    init(presenter: HomePresentationLogic, worker: HomeWorkerProtocol) {
        self.presenter = presenter
        self.worker = worker
    }

    nonisolated deinit {}

    func load() {
        let content = worker.fetchContent()
        categories = content.categories
        selectedCategoryID = content.categories.first?.id

        presenter.presentContent(.init(content: content, selectedCategoryID: selectedCategoryID))
    }

    func selectCategory(_ request: Home.SelectCategory.Request) {
        guard
            request.categoryID != selectedCategoryID,
            categories.contains(where: { $0.id == request.categoryID })
        else { return }

        selectedCategoryID = request.categoryID
        presenter.presentCategories(.init(categories: categories, selectedCategoryID: selectedCategoryID))
    }
}
