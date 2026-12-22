//
//  TabBarFactory.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 19/12/26.
//

public enum TabBarFactory {
    static func make(tabBarViewModel: TabBarViewModel) -> TabBarView {
        let view = TabBarView(viewModel: tabBarViewModel)

        return view
    }
}
