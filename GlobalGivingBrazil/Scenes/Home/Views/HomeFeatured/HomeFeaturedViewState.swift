//
//  HomeFeaturedViewState.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 21/12/26.
//

import Observation

@Observable
final class HomeFeaturedViewState {
    var state: HomeFeaturedState = .loading
}

enum HomeFeaturedState {
    case success(projects: [HomeHeroResponse.Project])
    case loading
    case failure
}
