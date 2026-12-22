//
//  HomeNearlyFundedSectionView.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 22/12/26.
//

import SwiftUI

struct HomeNearlyFundedSectionView: View {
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
                FundingCaptionView(percentage: project.percentage) {
                    Text("Faltam \(Text(project.remaining).font(.openSans(12, .openSansBold)).foregroundStyle(Color.brandSlate))")
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .contentShape(.rect)
    }
}
