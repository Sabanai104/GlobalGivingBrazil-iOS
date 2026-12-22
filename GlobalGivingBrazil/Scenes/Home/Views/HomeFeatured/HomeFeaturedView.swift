//
//  HomeProjectSections.swift
//  GlobalGivingBrazil
//

import SwiftUI

struct HomeFeaturedView: View {
    let route: (HomeRoute) -> Void
    private let viewModel: HomeFeaturedViewModelling
    @State private var viewState: HomeFeaturedViewState

    init(
        route: @escaping (HomeRoute) -> Void,
        viewModel: HomeFeaturedViewModelling,
        viewState: @escaping () -> HomeFeaturedViewState
    ) {
        self.route = route
        self.viewModel = viewModel
        self._viewState = State(initialValue: viewState())
    }

    var body: some View {
        switch viewState.state {
        case .success(let projects):
            header
            ScrollView(.horizontal) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(projects, id: \.id) { project in
                        Button { route(.project(id: project.id ?? 0)) } label: { card(project) }
                            .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }
            .scrollIndicators(.hidden)
            .scrollClipDisabled()
            .padding(.top, 10)
        case .loading:
            loading
                .task {
                    await viewModel.fetchHomeFeatured()
                }
        case .failure:
            header
            ProgressView()
                .frame(maxWidth: .infinity, minHeight: 132)
                .padding(.top, 10)
                .task {
                    await viewModel.fetchHomeFeatured()
                }
        }
    }

    private var header: some View {
        SectionHeader(title: "Projetos em destaque", linkTitle: "Ver todos") { route(.allProjects) }
    }

    private func card(_ project: HomeHeroResponse.Project) -> some View {
        let goal = project.goal ?? 0
        let funding = project.funding ?? 0
        let progress = goal > 0 ? min(max(funding / goal, 0), 1) : 0

        return VStack(alignment: .leading, spacing: 0) {
            FillImage(name: project.imageLink ?? "")
                .frame(height: 140)
            VStack(alignment: .leading, spacing: 0) {
                Eyebrow(text: project.country ?? "")
                Text(project.title ?? "")
                    .font(.aleo(15, relativeTo: .headline))
                    .foregroundStyle(Color.brandSlate)
                    .lineLimit(2, reservesSpace: true)
                    .padding(.top, 4)
                Spacer()
                FundingProgressBar(progress: progress)
                    .padding(.top, 10)
                FundingCaptionView(percentage: progress.formatted(.percent.precision(.fractionLength(0)))) {
                    Text("\(Text(funding, format: .currency(code: "USD").precision(.fractionLength(0))).font(.openSans(12, .openSansBold)).foregroundStyle(Color.brandSlate)) arrecadados")
                }
            }
            .padding(12)
        }
        .frame(width: 220, height: 270, alignment: .top)
        .cardSurface()
    }
}

extension HomeFeaturedView {
    private var loading: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                SkeletonBar(width: 200, height: 20)
                Spacer(minLength: 16)
                SkeletonBar(width: 70, height: 10)
            }
            .padding(.top, 20)
            .padding(.bottom, 8)
            .padding(.horizontal, 20)

            ScrollView(.horizontal) {
                HStack(alignment: .top, spacing: 14) {
                    loadingCard(lineWidths: (70, 180, 130), showsCaption: true)
                    loadingCard(lineWidths: (60, 170, 120), showsCaption: false)
                }
                .padding(.horizontal, 20)
            }
            .scrollDisabled(true)
            .scrollIndicators(.hidden)
            .scrollClipDisabled()
            .padding(.top, 4)
            .padding(.bottom, 8)
        }
        .skeletonShimmer()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Carregando projetos em destaque")
    }

    /// Cartão de projeto em loading. As larguras variam entre os cartões, como no design.
    private func loadingCard(
        lineWidths: (country: CGFloat, title: CGFloat, subtitle: CGFloat),
        showsCaption: Bool
    ) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Rectangle()
                .fill(Color.skeletonBlock)
                .frame(height: 132)
            VStack(alignment: .leading, spacing: 0) {
                SkeletonBar(width: lineWidths.country, height: 9)
                SkeletonBar(width: lineWidths.title, height: 13)
                    .padding(.top, 10)
                SkeletonBar(width: lineWidths.subtitle, height: 13)
                    .padding(.top, 6)
                SkeletonBar(width: .infinity, height: 6)
                    .padding(.top, 14)
                if showsCaption {
                    HStack {
                        SkeletonBar(width: 110, height: 9)
                        Spacer(minLength: 8)
                        SkeletonBar(width: 28, height: 9)
                    }
                    .padding(.top, 8)
                }
            }
            .padding(12)
        }
        .frame(width: 220, height: 244, alignment: .top)
        .cardSurface()
    }
}
