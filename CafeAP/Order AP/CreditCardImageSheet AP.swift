import SwiftUI

struct CreditCardImageSheet_AP: View {
    let imageName: String
    @Binding var isPresented: Bool
    let items: [MenuItem_AP]
    let totalPrice: String

    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 35)
                .fill(Color.white)
                .frame(maxWidth: 50, maxHeight: 5)
                .opacity(0.75)
                .padding()

            ZStack{
                RoundedRectangle(cornerRadius: 35)
                    .fill(Color.white)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .opacity(0.75)
                    .padding()
                
                Text(getOrderDetails())
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(Color(red: 197/255, green: 76/255, blue: 9/255))
                    .padding()
                    .fixedSize(horizontal: false, vertical: true)
                    .padding()
            }

                
            ZStack{
                RoundedRectangle(cornerRadius: 35)
                    .fill(Color.white)
                    .frame(maxWidth: 250, maxHeight: 300)
                    .opacity(0.75)
                    .overlay(
                        Image(imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                    )
                    .padding()
                }
            
            
            
            
            

            Button(action: {
                isPresented = false
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 0)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .opacity(0)

                    RoundedRectangle(cornerRadius: 35)
                        .fill(Color.white)
                        .frame(maxWidth: 100, maxHeight: 50)
                        .opacity(0.75)

                    Text("Ok")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(Color(red: 197/255, green: 76/255, blue: 9/255))

                }
            }
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(red: 251/255, green: 130/255, blue: 55/255))
    }

    func getOrderDetails() -> String {
        var details = "Items:\n"
        for item in items {
            details += "- \(item.name)\n"
        }
        details += "\nTotal Price: \(totalPrice)"
        return details
    }
}
