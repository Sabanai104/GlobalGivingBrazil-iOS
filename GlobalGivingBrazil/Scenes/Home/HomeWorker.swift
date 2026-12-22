//
//  HomeWorker.swift
//  GlobalGivingBrazil
//

import Foundation

protocol HomeWorkerProtocol {
    func fetchContent() -> HomeContent
}

/// Conteúdo estático da Home. Será substituído por um worker que consulta a API.
struct HomeStaticWorker: HomeWorkerProtocol {
    func fetchContent() -> HomeContent {
        HomeContent(
            highlight: .init(
                id: "china-earthquake",
                place: "China",
                title: "China Earthquake Relief Fund",
                imageName: "hero-china",
                kind: "Fundo emergencial",
                raised: 412_000
            ),
            categories: [
                .init(id: "featured", name: "Destaques"),
                .init(id: "new", name: "Novos"),
                .init(id: "nearly-funded", name: "Quase financiados"),
                .init(id: "education", name: "Educação")
            ],
            featuredProjects: [
                .init(
                    id: "usap-zimbabwe",
                    country: "Zimbabwe",
                    title: "Support the USAP Community School in Zimbabwe!",
                    imageName: "project-zimbabwe",
                    raised: 36_120,
                    progress: 0.72
                ),
                .init(
                    id: "children-zambia",
                    country: "Zâmbia",
                    title: "Helping Vulnerable Children in Zambia Thrive",
                    imageName: "project-zambia",
                    raised: 12_480,
                    progress: 0.48
                )
            ],
            impactStats: [
                .init(value: "24", label: "anos"),
                .init(value: "US$1,17 bi", label: "doados"),
                .init(value: "2,1 mi", label: "doadores"),
                .init(value: "46.762", label: "projetos"),
                .init(value: "175+", label: "países"),
                .init(value: "593", label: "empresas")
            ],
            steps: [
                .init(
                    title: "ONGs",
                    description: "Organizações do mundo todo entram na plataforma para captar recursos e ganhar novas habilidades."
                ),
                .init(
                    title: "Doadores",
                    description: "Você doa para seus projetos favoritos e recebe atualizações de como o dinheiro foi usado."
                ),
                .init(
                    title: "Empresas",
                    description: "Empresas e funcionários apoiam projetos de alto impacto com doações e subsídios."
                ),
                .init(
                    title: "Impacto",
                    description: "As ONGs ouvem a comunidade e testam novas formas de trabalhar."
                )
            ],
            mainDisaster: .init(
                id: "middle-east",
                place: "Oriente Médio",
                title: "Middle East Crisis Relief Fund",
                imageName: "disaster-middle-east"
            ),
            disasters: [
                .init(
                    id: "afghanistan",
                    place: "Afeganistão",
                    title: "Afghanistan Emergency Fund",
                    imageName: "disaster-afghanistan"
                ),
                .init(id: "haiti", place: "Haiti", title: "Haiti Crisis Relief Fund", imageName: "disaster-haiti"),
                .init(id: "sudan", place: "Sudão", title: "Sudan Emergency Fund", imageName: "disaster-sudan")
            ],
            nearlyFundedProjects: [
                .init(
                    id: "family-india",
                    country: "Índia",
                    title: "Help Rehabilitate Three in a Family",
                    imageName: "project-india",
                    remaining: 340,
                    progress: 0.92
                ),
                .init(
                    id: "widows-nigeria",
                    country: "Nigéria",
                    title: "Help 96 forgotten elderly widows in Lagos",
                    imageName: "project-nigeria",
                    remaining: 610,
                    progress: 0.88
                )
            ],
            articles: [
                .init(
                    id: "tax-season",
                    title: "Preparing for 2027 Tax Season",
                    summary: "Como as mudanças fiscais de 2026 afetam as doações em 2027.",
                    imageName: "project-zambia"
                ),
                .init(
                    id: "cnn-hero",
                    title: "Celebrating a CNN Hero",
                    summary: "Conheça Dr. Gladys Kalema-Zikusoka, uma das 5 heroínas da CNN.",
                    imageName: "project-zimbabwe"
                ),
                .init(
                    id: "diaspora",
                    title: "O futuro das doações da diáspora",
                    summary: "Como seguimos conectados aos lugares que importam para nós.",
                    imageName: "disaster-haiti"
                )
            ],
            trustSeals: [
                .init(symbol: .shield, issuer: "Charity Navigator", rating: "4 estrelas"),
                .init(symbol: .check, issuer: "Candid GuideStar", rating: "Platinum"),
                .init(symbol: .heart, issuer: "BBB", rating: "Accredited Charity"),
                .init(symbol: .shield, issuer: "Site seguro", rating: "SSL e PCI")
            ]
        )
    }
}
