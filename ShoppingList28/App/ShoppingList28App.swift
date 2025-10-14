//
//  ShoppingList28App.swift
//  ShoppingList28
//
//  Created by Nikita Tsomuk on 29.09.2025.
//

import SwiftUI

@main
struct ShoppingList28App: App {
    @AppStorage("isOnboardingCompleted") private var isOnboardingCompleted = false
    
    var body: some Scene {
        WindowGroup {
            if isOnboardingCompleted {
                ContentView()
            } else {
                OnboardingView(
                    startButton: BaseButton(
                        title: "Начать",
                        action: {
                            isOnboardingCompleted = true
                        }
                    ),
                    isOnboardingCompleted: $isOnboardingCompleted
                )
            }
        }
    }
}
