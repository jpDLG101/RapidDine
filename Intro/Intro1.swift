import SwiftUI

struct Intro1: View {
    @State private var seisDigitosAlert = false
    @State private var isMainViewActive = false
    @State private var pulsate = false

    var body: some View {
        ZStack {

            Image("Introback")
                .resizable()
                .scaledToFill()
                .edgesIgnoringSafeArea(.all)
                .blur(radius: 3)
            
            ScrollView(.vertical) {
                VStack {
                    Spacer().frame(height: 60)

                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 35)
                                .fill(Color.white)
                                .frame(width: 380)
                                .frame(height: 130)
                                .opacity(0.75)

                            Text("Welcome to RapidDine!")
                                .font(.system(size: 32, weight: .bold))
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                                .overlay(
                                    RadialGradient(
                                        gradient: Gradient(colors: [.red, .orange]),
                                        center: .center,
                                        startRadius: 0,
                                        endRadius: 215
                                    )
                                    .mask(Text("Welcome to RapidDine!")
                                        .font(.system(size: 32, weight: .bold))
                                        .multilineTextAlignment(.center)
                                        .fontWeight(.bold))
                                )
                        }
                    }

                    Spacer().frame(height: 50)

                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 35)
                                .fill(Color.white)
                                .frame(maxWidth: .infinity)
                                .frame(width: 250, height: 400)
                                .opacity(0.75)

                            Text("An app for\nregistering your\nbusiness and\nspeeding up\npayment\ncollection")
                                .font(.system(size: 32, weight: .bold))
                                .fontWeight(.bold)
                                .offset(y: -70)
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .overlay(
                                    RadialGradient(
                                        gradient: Gradient(colors: [.blue, .white]),
                                        center: .center,
                                        startRadius: 0,
                                        endRadius: 320
                                    )
                                    .mask(Text("An app for\nregistering your\nbusiness and\nspeeding up\npayment\ncollection")
                                        .font(.system(size: 32, weight: .bold))
                                        .multilineTextAlignment(.center)
                                        .offset(y: -70)
                                        .fontWeight(.bold))
                                )

                            Image(systemName: "storefront.fill")
                                .resizable()
                                .frame(width: 100, height: 100)
                                .foregroundColor(.blue)
                                .opacity(0.50)
                                .offset(y: 120)
                        }
                    }

                    Spacer().frame(height: 60)

                    HStack {
                        Image(systemName: "arrow.right")
                            .resizable()
                            .frame(width: 60, height: 50)
                            .foregroundColor(.white)
                            .opacity(0.75)
                            .scaleEffect(pulsate ? 1.2 : 1.0)
                            .onAppear() {
                                withAnimation(Animation.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                                    self.pulsate.toggle()
                                }
                            }
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
            .edgesIgnoringSafeArea(.all)
        }
    }
}

struct Intro1_Previews: PreviewProvider {
    static var previews: some View {
        Intro1()
    }
}
