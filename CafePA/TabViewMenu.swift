import SwiftUI

struct MainView: View {
    @StateObject private var order = Order() 

    var body: some View {
        TabView {
            ContentView_cafe()
                .tabItem {
                    Label("Menu", systemImage: "list.dash")
                }

            OrderView()
                .tabItem {
                    Label("Order", systemImage: "bag")
                }
        }
        .tabViewStyle(DefaultTabViewStyle())
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}
