import SwiftUI

struct ItemDetail_AP: View {
    @EnvironmentObject var order: Order_AP
    @State private var showAlert = false

    
    let item: MenuItem_AP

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

struct ItemDetail_AP_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            ItemDetail_AP(item: MenuItem_AP.example)
                .environmentObject(Order_AP())
        }
    }
}
