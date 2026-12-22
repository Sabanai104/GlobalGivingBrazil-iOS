//
//  HomeFactory.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 19/12/26.
//
import Foundation

enum HomeFactory {
    static func make(tabBar: TabBarViewModel) -> HomeView {
        
        let homeScene = HomeScene {
            tabBar.select($0)
        }
        let view = HomeView(scene: homeScene)
        
        return view
    }
}
