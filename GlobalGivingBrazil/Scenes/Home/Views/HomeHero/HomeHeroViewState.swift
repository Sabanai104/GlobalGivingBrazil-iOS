//
//  HomeHeroViewState.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 19/12/26.
//
import Foundation

@Observable
final class HomeHeroViewState {
    var state: HomeHeroState = .loading
}

enum HomeHeroState {
    case success(response: HomeHeroResponse)
    case failure
    case loading
}

