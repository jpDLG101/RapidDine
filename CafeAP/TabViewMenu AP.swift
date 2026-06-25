import SwiftUI

struct MainView_AP: View {
    @StateObject private var order = Order_AP()

    var body: some View {
        TabView {
            ContentView_cafe_AP()
                .tabItem {
                    Label("Menu", systemImage: "list.dash")
                }

            OrderView_AP()
                .tabItem {
                    Label("Order", systemImage: "bag")
                }
        }
        .tabViewStyle(DefaultTabViewStyle())

    }

}

struct MainView_AP_Previews: PreviewProvider {
    static var previews: some View {
        MainView_AP()
    }
}
