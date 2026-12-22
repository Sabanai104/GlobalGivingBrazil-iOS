//
//  TabBarView.swift
//  GlobalGivingBrazil
//

import SwiftUI

/// Barra de navegação flutuante em Liquid Glass.
struct TabBarView: View {
    static let height: CGFloat = 66

    let viewModel: TabBarViewModel
    @Namespace private var selectionNamespace

    var body: some View {
        HStack(spacing: 2.5) {
            ForEach(viewModel.items) { item in
                button(for: item)
            }
        }
        .padding(.horizontal, 9)
        .frame(height: Self.height)
        .frame(maxWidth: 480)
        .glassSurface(.regular)
        .animation(.snappy, value: viewModel.selection)
        // A barra tem altura fixa; textos maiores aparecem no visualizador de
        // conteúdo grande do sistema ao manter o item pressionado.
        .dynamicTypeSize(.large)
        .accessibilityElement(children: .contain)
        .accessibilityAddTraits(.isTabBar)
    }

    private func button(for item: TabBarModel) -> some View {
        let isSelected = viewModel.isSelected(item)

        return Button {
            viewModel.select(item.tab)
        } label: {
            VStack(spacing: 4) {
                Image(decorative: item.iconName)
                    .frame(width: 24, height: 24)
                Text(item.title)
                    .font(.openSans(10.5, .openSansSemiBold, relativeTo: .caption2))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .foregroundStyle(isSelected ? Color.brandOrangeDark : .textSecondary)
            .frame(maxWidth: .infinity)
            .frame(height: 54)
            .background {
                if isSelected {
                    Capsule()
                        .fill(Color.brandOrange.opacity(0.16))
                        .matchedGeometryEffect(id: "selection", in: selectionNamespace)
                }
            }
            .contentShape(.capsule)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(item.title)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
        .accessibilityShowsLargeContentViewer()
    }
}

#Preview {
    TabBarView(viewModel: TabBarViewModel())
        .padding(.horizontal, 16)
        .frame(maxHeight: .infinity, alignment: .bottom)
        .background(Color.screenBackground)
}
