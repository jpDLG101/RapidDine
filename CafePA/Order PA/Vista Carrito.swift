import SwiftUI
import CoreImage
import CoreImage.CIFilterBuiltins

struct CheckoutView: View {
    @EnvironmentObject var order: Order
    @State private var paymentType = "Cash"
    @State private var addLoyaltyDetails = false
    @State private var loyaltyNumber = ""
    @State private var tipAmount = 15
    @State private var showingPaymentAlert = false
    @State private var isShowingQRCode = false
    @State private var isShowingCreditCardImage = false

    let paymentTypes = ["Cash", "Credit Card"]
    let tipAmounts = [10, 15, 20, 25, 0]

    var total: Double {
        let baseTotal = Double(order.total)
        let tipValue = baseTotal / 100 * Double(tipAmount)
        return baseTotal + tipValue
    }

    var totalPrice: String {
        return total.formatted(.currency(code: "MXN"))
    }

    var body: some View {
        Form {
            Section {
                Picker("How do you want to pay?", selection: $paymentType) {
                    ForEach(paymentTypes, id: \.self) {
                        Text($0)
                    }
                }
            }

            Section("Add a tip?") {
                Picker("Percentage:", selection: $tipAmount) {
                    ForEach(tipAmounts, id: \.self) {
                        Text("\($0)%")
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
            }

            Section("Total: \(totalPrice)") {
                Button("Confirm order") {
                    if paymentType == "Cash" {
                        isShowingQRCode.toggle()
                    } else if paymentType == "Credit Card" {
                        isShowingCreditCardImage.toggle()
                    }
                }
            }
        }
        .navigationTitle("Payment")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $isShowingQRCode) {
            QRGeneratorSheet(items: order.items, totalPrice: totalPrice, isPresented: $isShowingQRCode)
        }
        .sheet(isPresented: $isShowingCreditCardImage) {
            CreditCardImageSheet(imageName: "apple_pay", isPresented: $isShowingCreditCardImage, items: order.items, totalPrice: totalPrice)
        }

        }
    }


struct CreditCardImageView: View {
    let imageName: String
    @Binding var isPresented: Bool

    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 35)
                .fill(Color.white)
                .frame(maxWidth: 50, maxHeight: 5)
                .opacity(0.75)
                .padding()

            RoundedRectangle(cornerRadius: 35)
                .fill(Color.white)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .opacity(0.75)
                .padding()

            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .padding()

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
}

struct QRCodeView: View {
    let data: Data

    var body: some View {
        Image(uiImage: UIImage(data: data) ?? UIImage())
            .resizable()
            .scaledToFit()
    }
}

struct CheckoutView_Previews: PreviewProvider {
    static var previews: some View {
        CheckoutView()
            .environmentObject(Order())
    }
}
