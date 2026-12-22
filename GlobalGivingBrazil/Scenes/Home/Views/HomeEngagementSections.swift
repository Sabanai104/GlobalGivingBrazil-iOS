//
//  HomeEngagementSections.swift
//  GlobalGivingBrazil
//

import SwiftUI

struct HomeNewsSection: View {
    let articles: [Home.Load.ViewModel.Article]
    let route: (HomeRoute) -> Void

    var body: some View {
        SectionHeader(title: "Novidades", linkTitle: "Blog") { route(.blog) }
        VStack(spacing: 8) {
            ForEach(articles) { article in
                Button { route(.article(id: 0)) } label: { card(article) }
                    .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 14)
    }

    private func card(_ article: Home.Load.ViewModel.Article) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(article.title)
                .font(.aleo(15, relativeTo: .headline))
                .foregroundStyle(Color.brandSlate)
            Text(article.summary)
                .font(.openSans(12))
                .foregroundStyle(Color.textSecondary)
                .padding(.top, 4)
            LinkLabel(text: "Ler mais", size: 11)
                .padding(.top, 6)
        }
        .multilineTextAlignment(.leading)
        .fixedSize(horizontal: false, vertical: true)
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.leading, 104)
        .background(alignment: .leading) {
            FillImage(name: article.imageName)
                .frame(width: 104)
        }
        .cardSurface()
    }
}

struct HomeGiftCardBanner: View {
    let route: (HomeRoute) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("Dê um vale-presente")
                .font(.aleo(20, relativeTo: .title3))
                .accessibilityAddTraits(.isHeader)
            Text("Quem recebe escolhe o projeto que quer apoiar.")
                .font(.openSans(12.5))
                .fixedSize(horizontal: false, vertical: true)
                .opacity(0.9)
            HStack(spacing: 8) {
                Button("Comprar") { route(.buyGiftCard) }
                    .buttonStyle(GlassButtonStyle(fontSize: 11, height: 36, horizontalPadding: 16))
                Button("Resgatar") { route(.redeemGiftCard) }
                    .buttonStyle(GlassButtonStyle(surface: .clear, fontSize: 11, height: 36, horizontalPadding: 16))
            }
            .padding(.top, 8)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .glassSurface(.dimmed, in: .rect(cornerRadius: 20))
        .padding(14)
        .frame(minHeight: 190, alignment: .bottom)
        .background { FillImage(name: "gift-card") }
        .clipShape(.rect(cornerRadius: 24))
        .padding(.horizontal, 20)
    }
}

struct HomeNewsletterBanner: View {
    let route: (HomeRoute) -> Void

    @State private var email = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Histórias que inspiram")
                .font(.aleo(20, relativeTo: .title3))
                .accessibilityAddTraits(.isHeader)
            Text("Receba histórias, promoções e campanhas de doação em dobro no seu e-mail.")
                .font(.openSans(13))
                .fixedSize(horizontal: false, vertical: true)
                .opacity(0.85)
            emailField
                .padding(.top, 10)
        }
        .foregroundStyle(.white)
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background { backdrop }
        .clipShape(.rect(cornerRadius: 24))
        .padding(.horizontal, 20)
    }

    private var emailField: some View {
        HStack(spacing: 8) {
            TextField(
                "E-mail",
                text: $email,
                prompt: Text(verbatim: "seu@email.com").foregroundStyle(.white.opacity(0.8))
            )
            .textFieldStyle(.plain)
            .font(.openSans(14))
            .tint(.white)
            .autocorrectionDisabled()
            .textContentType(.emailAddress)
            #if !os(macOS)
            .keyboardType(.emailAddress)
            .textInputAutocapitalization(.never)
            #endif
            Button("Inscrever") { route(.newsletter) }
                .buttonStyle(GlassButtonStyle(fontSize: 11, horizontalPadding: 16))
        }
        .padding(.leading, 18)
        .padding(.trailing, 5)
        .frame(minHeight: 50)
        .glassSurface(.clear)
    }

    private var backdrop: some View {
        LinearGradient(
            colors: [.brandTeal, .brandSlate],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .overlay(alignment: .topTrailing) {
            Circle()
                .fill(Color.brandOrange.opacity(0.5))
                .frame(width: 200, height: 200)
                .blur(radius: 40)
                .offset(x: 60, y: -90)
        }
    }
}
