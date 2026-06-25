import SwiftUI

@main
struct RapidDine: App {
    
    @StateObject private var userObservable = UserObservable()
    var order = Order()
    var orderAP = Order_AP()
    
    var body: some Scene {
        WindowGroup {
            TabViewIntro()
                .environmentObject(userObservable)
                .environmentObject(order)
                .environmentObject(orderAP)
        }
    }
}
	
