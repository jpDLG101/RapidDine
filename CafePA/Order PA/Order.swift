import SwiftUI

class Order: ObservableObject {
    @Published var items = [MenuItem]() {
        didSet {
            hasItems = !items.isEmpty
            print("hasItems updated to \(hasItems)")
        }
    }
    @Published var hasItems: Bool = false

    var total: Int {
        if items.count > 0 {
            return items.reduce(0) { $0 + $1.price }
        } else {
            return 0
        }
    }

    func add(item: MenuItem) {
        items.append(item)
        hasItems = true
    }

    func remove(item: MenuItem) {
        if let index = items.firstIndex(of: item) {
            items.remove(at: index)
            hasItems = !items.isEmpty 
        }
    }
}
