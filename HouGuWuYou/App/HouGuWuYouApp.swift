import SwiftUI

@main
struct HouGuWuYouApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}

/// 全局应用状态
class AppState: ObservableObject {
    @Published var currentUser: User?
    @Published var isAuthenticated = false
    
    func login(_ user: User) {
        currentUser = user
        isAuthenticated = true
    }
    
    func logout() {
        currentUser = nil
        isAuthenticated = false
    }
}
