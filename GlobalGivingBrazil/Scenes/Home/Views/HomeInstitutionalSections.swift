//
//  HomeInstitutionalSections.swift
//  GlobalGivingBrazil
//

import SwiftUI

struct HomeImpactSection: View {
    let stats: [Home.Load.ViewModel.Stat]

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 3)

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            SectionIntro(eyebrow: "Nosso impacto", title: "24 anos conectando quem quer ajudar")
            Text("A GlobalGiving conecta ONGs, doadores e empresas em quase todos os países do mundo.")
                .font(.openSans(14))
                .lineSpacing(2)
                .foregroundStyle(Color.textSecondary)
                .fixedSize(horizontal: false, vertical: true)

            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(stats) { stat in
                    VStack(spacing: 0) {
                        Text(stat.value)
                            .font(.aleo(19, relativeTo: .title3))
                            .foregroundStyle(Color.brandYellow)
                        Text(stat.label)
                            .font(.openSans(11, relativeTo: .caption))
                            .tracking(0.88)
                            .textCase(.uppercase)
                            .foregroundStyle(Color.textOnSlate)
                    }
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .accessibilityElement(children: .combine)
                }
            }
            .padding(20)
            .background(Color.brandSlate, in: .rect(cornerRadius: 24))
            .padding(.top, 10)
        }
        .padding(.horizontal, 20)
        .padding(.top, 36)
    }
}

struct HomeStepsSection: View {
    let steps: [Home.Load.ViewModel.Step]

    private let badgeColors: [Color] = [.brandTeal, .brandOrange, .brandSlate, .brandLime]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionIntro(eyebrow: "Como funciona", title: "Do seu celular até a comunidade")
            Grid(horizontalSpacing: 12, verticalSpacing: 12) {
                ForEach(Array(stride(from: 0, to: steps.count, by: 2)), id: \.self) { start in
                    GridRow {
                        ForEach(steps[start..<min(start + 2, steps.count)], content: card)
                    }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 44)
        .padding(.bottom, 6)
    }

    private func card(_ step: Home.Load.ViewModel.Step) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(step.number, format: .number)
                .font(.openSans(14, .openSansExtraBold))
                .foregroundStyle(.white)
                .frame(width: 34, height: 34)
                .background(badgeColors[(step.number - 1) % badgeColors.count], in: .circle)
            Text(step.title)
                .font(.openSans(12, .openSansBold))
                .tracking(0.96)
                .textCase(.uppercase)
                .foregroundStyle(Color.brandSlate)
                .padding(.top, 10)
            Text(step.description)
                .font(.openSans(12.5))
                .lineSpacing(1)
                .foregroundStyle(Color.textSecondary)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 4)
        }
        .padding(14)
        .frame(maxWidth: .infinity, minHeight: 203, maxHeight: .infinity, alignment: .topLeading)
        .cardSurface()
        .accessibilityElement(children: .combine)
    }
}

struct HomeTrustSection: View {
    let seals: [Home.Load.ViewModel.TrustSeal]

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            SectionIntro(eyebrow: "Doação segura", title: "Confiança verificada")
            Grid(horizontalSpacing: 10, verticalSpacing: 10) {
                ForEach(Array(stride(from: 0, to: seals.count, by: 2)), id: \.self) { start in
                    GridRow {
                        ForEach(seals[start..<min(start + 2, seals.count)], content: card)
                    }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 30)
        .padding(.bottom, 8)
    }

    private func card(_ seal: Home.Load.ViewModel.TrustSeal) -> some View {
        HStack(spacing: 10) {
            Image(seal.iconName)
                .foregroundStyle(Color.brandTeal)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 0) {
                Text(seal.issuer)
                    .font(.openSans(12))
                    .minimumScaleFactor(0.8)
                    .lineLimit(1)
                Text(seal.rating)
                    .font(.openSans(12, .openSansBold))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .foregroundStyle(Color.brandSlate)
        }
        .padding(12)
        .frame(maxWidth: .infinity, minHeight: 58, maxHeight: .infinity, alignment: .leading)
        .overlay {
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(Color.brandGray)
        }
        .accessibilityElement(children: .combine)
    }
}

struct HomeFooter: View {
    var body: some View {
        VStack(spacing: 12) {
            Image("logo-footer")
                .resizable()
                .scaledToFit()
                .frame(height: 22)
                .accessibilityLabel("GlobalGiving")
            Text("Central de ajuda · Contato · Privacidade · Termos\n© 2000–2026 GlobalGiving, organização 501(c)(3)")
                .font(.openSans(11, relativeTo: .caption))
                .lineSpacing(1.5)
                .multilineTextAlignment(.center)
                .foregroundStyle(Color.textTertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 20)
        .padding(.top, 20)
    }
}
