//
//  HomeModels.swift
//  GlobalGivingBrazil
//

import Foundation

// MARK: - Entidades

struct HomeContent {
    struct Campaign {
        let id: String
        let place: String
        let title: String
        let imageName: String
        var kind: String?
        var raised: Decimal = 0
    }

    struct Project {
        let id: String
        let country: String
        let title: String
        let imageName: String
        /// Valor arrecadado em dólares.
        var raised: Decimal = 0
        /// Valor que falta para a meta, em dólares.
        var remaining: Decimal = 0
        /// Fração arrecadada, de 0 a 1.
        let progress: Double
    }

    struct Category: Equatable {
        let id: String
        let name: String
    }

    struct ImpactStat {
        let value: String
        let label: String
    }

    struct Step {
        let title: String
        let description: String
    }

    struct Article {
        let id: String
        let title: String
        let summary: String
        let imageName: String
    }

    struct TrustSeal {
        enum Symbol { case shield, check, heart }
        let symbol: Symbol
        let issuer: String
        let rating: String
    }

    let highlight: Campaign
    let categories: [Category]
    let featuredProjects: [Project]
    let impactStats: [ImpactStat]
    let steps: [Step]
    let mainDisaster: Campaign
    let disasters: [Campaign]
    let nearlyFundedProjects: [Project]
    let articles: [Article]
    let trustSeals: [TrustSeal]
}

// MARK: - Casos de uso

enum Home {
    enum Load {
        struct Response {
            let content: HomeContent
            let selectedCategoryID: String?
        }

        struct ViewModel {
            struct Highlight {
                let id: String
                let eyebrow: String
                let title: String
                let imageName: String
                let raised: String
            }

            struct FeaturedProject: Identifiable {
                let id: String
                let country: String
                let title: String
                let imageName: String
                let raised: String
                let progress: Double
                let percentage: String
            }

            struct NearlyFundedProject: Identifiable {
                let id: String
                let country: String
                let title: String
                let imageName: String
                let remaining: String
                let progress: Double
                let percentage: String
            }

            struct Stat: Identifiable {
                var id: String { label }
                let value: String
                let label: String
            }

            struct Step: Identifiable {
                var id: Int { number }
                let number: Int
                let title: String
                let description: String
            }

            struct Disaster: Identifiable {
                let id: String
                let place: String
                let title: String
                let imageName: String
            }

            struct Article: Identifiable {
                let id: String
                let title: String
                let summary: String
                let imageName: String
            }

            struct TrustSeal: Identifiable {
                var id: String { issuer }
                let iconName: String
                let issuer: String
                let rating: String
            }

            let highlight: Highlight
            let featuredProjects: [FeaturedProject]
            let stats: [Stat]
            let steps: [Step]
            let mainDisaster: Disaster
            let disasters: [Disaster]
            let nearlyFundedProjects: [NearlyFundedProject]
            let articles: [Article]
            let trustSeals: [TrustSeal]
        }
    }

    enum SelectCategory {
        struct Request {
            let categoryID: String
        }

        struct Response {
            let categories: [HomeContent.Category]
            let selectedCategoryID: String?
        }

        struct ViewModel {
            struct Chip: Identifiable, Equatable {
                let id: String
                let name: String
                let isSelected: Bool
            }

            let chips: [Chip]
        }
    }
}
