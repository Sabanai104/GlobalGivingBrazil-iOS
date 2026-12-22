//
//  HomePresenter.swift
//  GlobalGivingBrazil
//

import Foundation

protocol HomePresentationLogic {
    func presentContent(_ response: Home.Load.Response)
    func presentCategories(_ response: Home.SelectCategory.Response)
}

final class HomePresenter: HomePresentationLogic {
    private weak var store: HomeStoring?
    private let locale = Locale(identifier: "pt_BR")

    init(store: HomeStoring) {
        self.store = store
    }

    nonisolated deinit {}

    func presentContent(_ response: Home.Load.Response) {
        let content = response.content

        presentCategories(.init(
            categories: content.categories,
            selectedCategoryID: response.selectedCategoryID
        ))
        store?.displayContent(.init(
            highlight: .init(
                id: content.highlight.id,
                eyebrow: [content.highlight.place, content.highlight.kind].compactMap(\.self).joined(separator: " · "),
                title: content.highlight.title,
                imageName: content.highlight.imageName,
                raised: compactDollars(content.highlight.raised)
            ),
            featuredProjects: content.featuredProjects.map {
                .init(
                    id: $0.id,
                    country: $0.country,
                    title: $0.title,
                    imageName: $0.imageName,
                    raised: dollars($0.raised),
                    progress: $0.progress,
                    percentage: percentage($0.progress)
                )
            },
            stats: content.impactStats.map { .init(value: $0.value, label: $0.label) },
            steps: content.steps.enumerated().map { index, step in
                .init(number: index + 1, title: step.title, description: step.description)
            },
            mainDisaster: disaster(content.mainDisaster),
            disasters: content.disasters.map(disaster),
            nearlyFundedProjects: content.nearlyFundedProjects.map {
                .init(
                    id: $0.id,
                    country: $0.country,
                    title: $0.title,
                    imageName: $0.imageName,
                    remaining: dollars($0.remaining),
                    progress: $0.progress,
                    percentage: percentage($0.progress)
                )
            },
            articles: content.articles.map {
                .init(id: $0.id, title: $0.title, summary: $0.summary, imageName: $0.imageName)
            },
            trustSeals: content.trustSeals.map {
                .init(iconName: iconName(for: $0.symbol), issuer: $0.issuer, rating: $0.rating)
            }
        ))
    }

    func presentCategories(_ response: Home.SelectCategory.Response) {
        store?.displayCategories(.init(
            chips: response.categories.map {
                .init(id: $0.id, name: $0.name, isSelected: $0.id == response.selectedCategoryID)
            }
        ))
    }

    // MARK: Formatação

    private func disaster(_ campaign: HomeContent.Campaign) -> Home.Load.ViewModel.Disaster {
        .init(id: campaign.id, place: campaign.place, title: campaign.title, imageName: campaign.imageName)
    }

    private func dollars(_ value: Decimal) -> String {
        "US$ " + value.formatted(.number.precision(.fractionLength(0)).locale(locale))
    }

    private func compactDollars(_ value: Decimal) -> String {
        "US$ " + value.formatted(.number.notation(.compactName).locale(locale))
    }

    private func percentage(_ value: Double) -> String {
        value.formatted(.percent.precision(.fractionLength(0)).locale(locale))
    }

    private func iconName(for symbol: HomeContent.TrustSeal.Symbol) -> String {
        switch symbol {
        case .shield: "icon-shield"
        case .check: "icon-check"
        case .heart: "icon-heart"
        }
    }
}
