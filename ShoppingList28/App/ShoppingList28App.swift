//
//  ShoppingList28App.swift
//  ShoppingList28
//
//  Created by Nikita Tsomuk on 29.09.2025.
//

import SwiftUI
import Combine

@main
struct ShoppingList28App: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            if appState.isOnboardingCompleted {
                ContentView()
                    .environmentObject(appState)
            } else {
                OnboardingView(isOnboardingCompleted: $appState.isOnboardingCompleted)
                    .environmentObject(appState) 
            }
        }
    }
}
