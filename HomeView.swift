import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var userObservable: UserObservable

    var body: some View {
        TabView {
            Cafeterias(name: userObservable.user?.name ?? "")
                .tabItem {
                    Label("Coffee Shops", systemImage: "book.fill")
                }

            NavigationView {
                registro()
                    .navigationBarTitle("")
                    .navigationBarHidden(true)
            }
            .tabItem {
                Label("Register", systemImage: "doc.text.image.fill")
            }
        }
        .onAppear() {
            UITabBar.appearance().backgroundColor = .white
        }
        .tint(Color(red: 197/255, green: 76/255, blue: 6/255))
        .navigationBarHidden(true)
        .tabViewStyle(DefaultTabViewStyle())
    }
}

