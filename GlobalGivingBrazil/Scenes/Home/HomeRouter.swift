//
//  HomeRouter.swift
//  GlobalGivingBrazil
//

import Foundation

enum HomeRoute {
    case search
    case allProjects
    case buyGiftCard
    case redeemGiftCard
    case notifications
    case cart
    case donate(id: Int)
    case project(id: Int)
    case article(id: Int)
    case blog
    case newsletter
}

protocol HomeRouting {
    func route(to route: HomeRoute)
}

final class HomeRouter: HomeRouting {
    private let selectTab: (MainTab) -> Void

    init(selectTab: @escaping (MainTab) -> Void) {
        self.selectTab = selectTab
    }

    nonisolated deinit {}

    func route(to route: HomeRoute) {
        switch route {
        case .search, .allProjects:
            selectTab(.explore)
        case .buyGiftCard, .redeemGiftCard:
            selectTab(.gifts)
        case .notifications, .cart, .donate, .project, .article, .blog, .newsletter:
            // TODO: navegar quando essas telas existirem.
            break
        }
    }
}
