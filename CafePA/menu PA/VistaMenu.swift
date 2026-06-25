import SwiftUI

struct ContentView_cafe: View {
    let menu = Bundle.main.decode([MenuSection].self, from: "menu.json")
        
    var body: some View {
        NavigationStack {
            List {
                ForEach(menu) { section in
                    Section(section.name) {
                        ForEach(section.items) { item in
                            NavigationLink(value: item) {
                                ItemRow(item: item)
                            }
                        }
                    }
                }
            }
            .navigationDestination(for: MenuItem.self) { item in
                ItemDetail(item: item)
            }
            .navigationTitle("Prepa Anáhuac Toluca")
            .listStyle(.grouped)
        }
    }
}

struct ContentView_cafe_Previews: PreviewProvider {
    static var previews: some View {
        ContentView_cafe()
    }
}
