import SwiftUI

@main
struct FindMusiciansApp: App {
    
    init() {
        // Configuração do Firebase (quando implementar)
        // FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(AuthViewModel())
                .environmentObject(SearchViewModel())
        }
    }
}
