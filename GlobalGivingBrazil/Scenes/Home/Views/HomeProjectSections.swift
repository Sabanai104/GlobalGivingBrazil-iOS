//
//  HomeProjectSections.swift
//  GlobalGivingBrazil
//

import SwiftUI

struct HomeFeaturedSection: View {
    let projects: [Home.Load.ViewModel.FeaturedProject]
    let route: (HomeRoute) -> Void

    var body: some View {
        SectionHeader(title: "Projetos em destaque", linkTitle: "Ver todos") { route(.allProjects) }
        ScrollView(.horizontal) {
            HStack(alignment: .top, spacing: 14) {
                ForEach(projects) { project in
                    Button { route(.project(id: 0)) } label: { card(project) }
                        .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
        }
        .scrollIndicators(.hidden)
        .scrollClipDisabled()
        .padding(.top, 10)
    }

    private func card(_ project: Home.Load.ViewModel.FeaturedProject) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            FillImage(name: project.imageName)
                .frame(height: 132)
            VStack(alignment: .leading, spacing: 0) {
                Eyebrow(text: project.country)
                Text(project.title)
                    .font(.aleo(15, relativeTo: .headline))
                    .foregroundStyle(Color.brandSlate)
                    .lineLimit(2, reservesSpace: true)
                    .padding(.top, 4)
                FundingProgressBar(progress: project.progress)
                    .padding(.top, 10)
                FundingCaption(percentage: project.percentage) {
                    Text("\(Text(project.raised).font(.openSans(12, .openSansBold)).foregroundStyle(Color.brandSlate)) arrecadados")
                }
            }
            .padding(12)
        }
        .frame(width: 220)
        .cardSurface()
    }
}

struct HomeNearlyFundedSection: View {
    let projects: [Home.Load.ViewModel.NearlyFundedProject]
    let route: (HomeRoute) -> Void

    var body: some View {
        SectionHeader(title: "Quase financiados", linkTitle: "Ver todos") { route(.allProjects) }
        ForEach(projects) { project in
            Button { route(.project(id: 0)) } label: { row(project) }
                .buttonStyle(.plain)
        }
    }

    private func row(_ project: Home.Load.ViewModel.NearlyFundedProject) -> some View {
        HStack(spacing: 12) {
            FillImage(name: project.imageName)
                .frame(width: 92, height: 72)
                .clipShape(.rect(cornerRadius: 14))
            VStack(alignment: .leading, spacing: 0) {
                Eyebrow(text: project.country, size: 10)
                Text(project.title)
                    .font(.aleo(15, relativeTo: .headline))
                    .foregroundStyle(Color.brandSlate)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 2)
                FundingProgressBar(progress: project.progress)
                    .padding(.top, 6)
                FundingCaption(percentage: project.percentage) {
                    Text("Faltam \(Text(project.remaining).font(.openSans(12, .openSansBold)).foregroundStyle(Color.brandSlate))")
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .contentShape(.rect)
    }
}

/// Linha abaixo da barra de progresso: valor à esquerda, porcentagem à direita.
private struct FundingCaption<Amount: View>: View {
    let percentage: String
    @ViewBuilder let amount: Amount

    var body: some View {
        HStack {
            amount
            Spacer(minLength: 4)
            Text(percentage)
        }
        .font(.openSans(12))
        .foregroundStyle(Color.textSecondary)
        .lineLimit(1)
        .minimumScaleFactor(0.8)
        .padding(.top, 6)
    }
}
