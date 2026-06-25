import SwiftUI

struct TabViewIntro: View {
    var body: some View {
        TabView {
            introPerso()
                .tabItem {
                    Label("introPerso", systemImage: "1.circle")
                }
            introProble()
                .tabItem {
                    Label("introPerso", systemImage: "1.circle")
                }
            Intro1()
                .tabItem {
                    Label("Intro1", systemImage: "2.circle")
                }
            Intro2()
                .tabItem {
                    Label("Intro2", systemImage: "3.circle")
                }
            Intro3()
                .tabItem {
                    Label("Intro3", systemImage: "4.circle")
                }
            
        }
        .tabViewStyle(.page(indexDisplayMode: .always))
        .edgesIgnoringSafeArea(.vertical)
        .indexViewStyle(.page(backgroundDisplayMode: .automatic))
    }
}
