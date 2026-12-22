//
//  FundingCaptionView.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 22/12/26.
//
import SwiftUI

struct FundingCaptionView<Amount: View>: View {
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
