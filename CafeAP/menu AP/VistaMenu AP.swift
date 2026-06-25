import SwiftUI

struct ContentView_cafe_AP: View {
    let menu = Bundle.main.decode([MenuSection_AP].self, from: "menuAP.json")
        
    var body: some View {
        NavigationStack {
            List {
                ForEach(menu) { section in
                    Section(section.name) {
                        ForEach(section.items) { item in
                            NavigationLink(value: item) {
                                ItemRow_AP(item: item)
                            }
                        }
                    }
                }
            }
            .navigationDestination(for: MenuItem_AP.self) { item in
                ItemDetail_AP(item: item)
            }
            .navigationTitle("Caffè Macs Apple Park")
            .listStyle(.grouped)
        }
    }
}

struct ContentView_cafe_AP_Previews: PreviewProvider {
    static var previews: some View {
        ContentView_cafe_AP()
    }
}
