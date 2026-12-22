//
//  GlobalGivingBrazilApp.swift
//  GlobalGivingBrazil
//
//  Created by Gabriel Sabanai on 19/12/26.
//

import SwiftUI

@main
struct GlobalGivingBrazilApp: App {
    @State private var showsSplash = true

    init() {
        BrandFont.registerAll()
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                // O app já é montado por baixo, então a Home carrega durante a splash.
                MainTabView()

                if showsSplash {
                    SplashView {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            showsSplash = false
                        }
                    }
                    .transition(.opacity.combined(with: .scale(scale: 1.15)))
                    .zIndex(1)
                }
            }
        }
    }
}
