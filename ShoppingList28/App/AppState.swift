import SwiftUI
import Combine

@MainActor
final class AppState: ObservableObject {
    @AppStorage("isOnboardingCompleted") var isOnboardingCompleted = false
    @AppStorage("selectedTheme") var selectedTheme: Theme = .system
    
    
    enum Theme: String, CaseIterable {
        
        case light = "light"
        case dark = "dark"
        case system = "system"
        
        var displayName: String {
            switch self {
            case .light: return "Светлая"
            case .dark: return "Тёмная"
            case .system: return "Системная"
            }
        }
        var colorScheme: ColorScheme? {
            switch self {
            case .light: return .light
            case .dark: return .dark
            case .system: return nil
            }
        }
    }
}
