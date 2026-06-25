import SwiftUI

struct ContentView: View {
    @State private var showLoginView = true
    @StateObject private var userObservable = UserObservable()

    var body: some View {
        if showLoginView {
            LoginView(user: .constant(nil), localDatabase: LocalDatabase.shared, backgroundImage: Image("login_background"), onLoginSuccess: { user in
                userObservable.user = user
                showLoginView = false
            })
        } else {
            HomeView()
                .environmentObject(userObservable)
        }
    }
}



class UserObservable: ObservableObject {
    @Published var user: User?

    init(user: User? = nil) {
        self.user = user
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
