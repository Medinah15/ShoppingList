//
//  ShoppingList28App.swift
//  ShoppingList28
//
//  Created by Nikita Tsomuk on 29.09.2025.
//

import SwiftUI
import SwiftData

@main
struct ShoppingList28App: App {
    @StateObject private var appState = AppState()
    @AppStorage("appTheme") private var appThemeRaw: String = AppTheme.system.rawValue
    
    private var appTheme: AppTheme { AppTheme(rawValue: appThemeRaw) ?? .system }
    
    var body: some Scene {
        WindowGroup {
            Group {
                if appState.isOnboardingCompleted {
                    ContentView()
                } else {
                    OnboardingView(isOnboardingCompleted: $appState.isOnboardingCompleted)
                }
            }
            .preferredColorScheme(appTheme.colorScheme)
        }
        .modelContainer(for: [ListEntity.self, ShoppingItemEntity.self]) 
    }
}
