import SwiftUI

struct Intro3: View {
    @State private var seisDigitosAlert = false
    @State private var isMainViewActive = false
    @State private var pulsate = false
    @State private var showContentView = false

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
                                        .fontWeight(.bold)
                                    )
                                )
                        }
                    }

                    Spacer().frame(height: 50)

                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 35)
                                .fill(Color.white)
                                .frame(width: 250, height: 400)
                                .opacity(0.75)

                            Text("Perfect for\nsmall\nbusiness")
                                .font(.system(size: 32, weight: .bold))
                                .fontWeight(.bold)
                                .offset(y: -80)
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .overlay(
                                    RadialGradient(
                                        gradient: Gradient(colors: [.purple, .gray]),
                                        center: .center,
                                        startRadius: 0,
                                        endRadius: 320
                                    )
                                    .mask(Text("Perfect for\nsmall\nbusiness")
                                        .font(.system(size: 32, weight: .bold))
                                        .multilineTextAlignment(.center)
                                        .offset(y: -80)
                                        .fontWeight(.bold)
                                    )
                                )

                            Image(systemName: "wrench.and.screwdriver.fill")
                                .resizable()
                                .frame(width: 170, height: 160)
                                .foregroundColor(.purple)
                                .opacity(0.70)
                                .offset(y: 100)
                        }
                    }

                    Spacer().frame(height: 60)

                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 35)
                                .fill(Color.white)
                                .frame(maxWidth: 220, maxHeight: .infinity)
                                .opacity(0.75)

                            Button(action: {
                                showContentView = true
                            }) {
                                Text("Start")
                                    .font(.system(size: 40, weight: .bold))
                                    .foregroundColor(Color(red: 197/255, green: 76/255, blue: 9/255))
                            }

                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding()
            .edgesIgnoringSafeArea(.all)
            .fullScreenCover(isPresented: $showContentView) {
                ContentView()
            }
            
        }
    }
}

struct Intro3_Previews: PreviewProvider {
    static var previews: some View {
        Intro3()
    }
}
