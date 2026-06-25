import SwiftUI

struct introPerso: View {
    
    @State private var seisDigitosAlert = false
    @State private var isMainViewActive = false
    @State private var pulsate = false
    
    var body: some View {
        
        ScrollView(.vertical) {
        
            VStack{
                Spacer().frame(height: 60)
                
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                            .frame(width: 357)
                            .frame(height: 130)
                            .opacity(0.75)

                        Text("Welcome to my project for the Swift Student Challenge 2024")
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
                                .mask(Text("Welcome to my project for the Swift Student Challenge 2024")
                                    .font(.system(size: 32, weight: .bold))
                                    .multilineTextAlignment(.center)
                                    .fontWeight(.bold))
                            )
                    }
                }

                
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                            .frame(width: 175, height: 175)
                            .opacity(0.75)
                        
                        Text("My name is \n Juan Pablo \n De León \n Gómez")
                            .font(.system(size: 25, weight: .bold))
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.blue, .white]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 215
                                )
                                .mask(Text("My name is \n Juan Pablo \n De León \n Gómez")
                                    .font(.system(size: 25, weight: .bold))
                                    .multilineTextAlignment( .center)
                                    .fontWeight(.bold)
                                    .padding()
                                )
                            )
                        
                    }
                    
                    Image("memoji")
                        .resizable()
                        .frame(width: 175, height: 175)
                    
                    
                }
                
                Spacer().frame(height: 15)
                
                HStack {
                    VStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white)
                                .frame(width: 357)
                                .frame(height: 380)
                                .opacity(0.75)
                            
                            
                            Text("I am 17 years old and live in Mexico")
                                .font(.system(size: 25, weight: .bold))
                                .fontWeight(.bold)
                                .offset(y: -130)
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .overlay(
                                    RadialGradient(
                                        gradient: Gradient(colors: [.purple, .gray]),
                                        center: .center,
                                        startRadius: 0,
                                        endRadius: 320
                                    )
                                    .mask(Text("I am 17 years old and live in Mexico")
                                        .font(.system(size: 25, weight: .bold))
                                        .multilineTextAlignment(.center)
                                        .offset(y: -130)
                                        .fontWeight(.bold))
                                )
                            
                            
                            Image("map")
                                .resizable()
                                .frame(width: 300, height: 250)
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                                .offset(y: 40)
                            
                            
                            
                        }
                        
                    }
                }
            }
            
        }
            
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(Color(red: 251/255, green: 130/255, blue: 55/255))
        .edgesIgnoringSafeArea(.all)
    }
}
