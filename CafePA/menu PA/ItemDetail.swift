import SwiftUI

struct ItemDetail: View {
    @EnvironmentObject var order: Order
    @State private var showAlert = false

    
    let item: MenuItem

    var body: some View {
        VStack {
            ZStack(alignment: .bottomTrailing) {
                Image(item.mainImage)
                    .resizable()
                    .scaledToFit()

                Text("Photo: \(item.photoCredit)")
                    .padding(4)
                    .background(Color.black)
                    .font(.caption)
                    .foregroundColor(.white)
                    .offset(x: -5, y: -5)
            }

            Text(item.description)
                .padding()

            Button("Order This") {
                order.add(item: item)
                showAlert = true
                
                
            }
            .buttonStyle(.borderedProminent)
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Item Added to Your Order"),
                    message: Text("The item has been added to your order."),
                    dismissButton: .default(Text("Ok"))
                )
            }

            Spacer()
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ItemDetail_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            ItemDetail(item: MenuItem.example)
                .environmentObject(Order())
        }
    }
}
