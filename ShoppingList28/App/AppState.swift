import SwiftUI

@MainActor
final class AppState: ObservableObject {
    @AppStorage("isOnboardingCompleted") var isOnboardingCompleted = false
    
}
