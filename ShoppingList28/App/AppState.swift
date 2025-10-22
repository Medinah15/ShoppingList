import SwiftUI
import Combine

@MainActor
final class AppState: ObservableObject {
    @AppStorage("isOnboardingCompleted") var isOnboardingCompleted = false
}
