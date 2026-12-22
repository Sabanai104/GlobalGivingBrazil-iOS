//
//  HomeDisastersSection.swift
//  GlobalGivingBrazil
//

import SwiftUI

struct HomeDisastersSection: View {
    let main: Home.Load.ViewModel.Disaster
    let others: [Home.Load.ViewModel.Disaster]
    let route: (HomeRoute) -> Void

    var body: some View {
        SectionHeader(title: "Recuperação de desastres", linkTitle: "Ver todos") { route(.allProjects) }
        mainCard
            .padding(.horizontal, 20)
            .padding(.top, 12)
        ScrollView(.horizontal) {
            HStack(alignment: .top, spacing: 12) {
                ForEach(others) { disaster in
                    Button { route(.project(id: 0)) } label: { card(disaster) }
                        .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 20)
        }
        .scrollIndicators(.hidden)
        .padding(.top, 18)
    }

    private var mainCard: some View {
        VStack(alignment: .leading, spacing: 2) {
            Eyebrow(text: main.place, color: .white)
            Text(main.title)
                .font(.aleo(20, relativeTo: .title3))
                .fixedSize(horizontal: false, vertical: true)
            HStack(spacing: 10) {
                Button("Doar") { route(.donate(id: 0)) }
                    .buttonStyle(GlassButtonStyle(height: 38))
                Text("Ajuda local e confiável")
                    .font(.openSans(12, .openSansBold))
                    .lineLimit(1)
                    .padding(.horizontal, 14)
                    .frame(minHeight: 38)
                    .glassSurface(.clear)
            }
            .padding(.top, 8)
        }
        .foregroundStyle(.white)
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 200, alignment: .bottomLeading)
        .background {
            FillImage(name: main.imageName)
                .overlay {
                    LinearGradient(
                        colors: [.brandSlateDark.opacity(0.1), .brandSlateDark.opacity(0.85)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                }
        }
        .clipShape(.rect(cornerRadius: 24))
    }

    private func card(_ disaster: Home.Load.ViewModel.Disaster) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            FillImage(name: disaster.imageName)
                .frame(height: 100)
                .clipShape(.rect(cornerRadius: 16))
                .padding(.bottom, 6)
            Eyebrow(text: disaster.place, size: 10)
            Text(disaster.title)
                .font(.aleo(14, relativeTo: .headline))
                .foregroundStyle(Color.brandSlate)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(width: 150, alignment: .leading)
        .contentShape(.rect)
    }
}
