import SwiftUI

struct ConfirmationSheet: View {
    var cafeName: String
    var selectedImage: String

    var body: some View {
        VStack {
            Text("Business Name: \(cafeName)")
                .foregroundColor(Color(red: 94/255, green: 94/255, blue: 94/255))
                .font(.system(size: 30, weight: .bold))
                .padding()
            
            Image(selectedImage)
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
                .padding()
            
            Text("Thank you for submitting your registration, our team is analyzing all the information, we will contact you soon.")
                .multilineTextAlignment(.center)
                .foregroundColor(Color(red: 94/255, green: 94/255, blue: 94/255))
                .font(.system(size: 25))
                .padding()
            
            Button(action: {
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let mainWindow = windowScene.windows.first {
                    mainWindow.rootViewController?.dismiss(animated: true, completion: nil)
                }
            }) {
                Text("Go Back")
                    .padding()
                    .foregroundColor(Color(red: 94/255, green: 94/255, blue: 94/255))
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.orange)
                            
                    )
            }
            .padding()
        }
        .padding()
    }
}




