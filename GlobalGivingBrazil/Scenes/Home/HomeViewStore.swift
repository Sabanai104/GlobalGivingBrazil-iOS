//
//  HomeViewStore.swift
//  GlobalGivingBrazil
//

import Observation

protocol HomeStoring: AnyObject {
    func displayContent(_ viewModel: Home.Load.ViewModel)
    func displayCategories(_ viewModel: Home.SelectCategory.ViewModel)
}

/// Estado observável da tela. Faz o papel que o ViewController tem no VIP com UIKit.
@Observable
final class HomeViewStore: HomeStoring {
    private(set) var content: Home.Load.ViewModel?
    private(set) var chips: [Home.SelectCategory.ViewModel.Chip] = []

    nonisolated deinit {}

    func displayContent(_ viewModel: Home.Load.ViewModel) {
        content = viewModel
    }

    func displayCategories(_ viewModel: Home.SelectCategory.ViewModel) {
        chips = viewModel.chips
    }
}
