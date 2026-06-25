import SwiftUI

struct introProble: View {
    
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

                        Text("My friends and I are tired\nof the long lines at our school cafeteria.")
                            .font(.system(size: 25, weight: .bold))
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.pink, .white]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 315
                                )
                                .mask(Text("My friends and I are tired\nof the long lines at our school cafeteria.")
                                    .font(.system(size: 25, weight: .bold))
                                    .multilineTextAlignment(.center)
                                    .fontWeight(.bold))
                            )
                    }
                }

                
                HStack {
                    
                    
                    Image("memoji 2")
                        .resizable()
                        .frame(width: 175, height: 175)
                    
                
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                            .frame(width: 175, height: 175)
                            .opacity(0.75)
                        
                        Text("We don't have time to eat!")
                            .font(.system(size: 25, weight: .bold))
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.green, .white]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 215
                                )
                                .mask(Text("We don't have time to eat!")
                                    .font(.system(size: 25, weight: .bold))
                                    .multilineTextAlignment( .center)
                                    .fontWeight(.bold)
                                    .padding()
                                )
                            )
                        
                    }
                    

                    
                    
                }
                
                Spacer().frame(height: 15)
                
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                            .frame(width: 357)
                            .frame(height: 140)
                            .opacity(0.75)
                        
                        
                        Text("So I took advantage of this competition to develop\nmy first Swift project")
                            .font(.system(size: 25, weight: .bold))
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.blue, .white]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 340
                                )
                                .mask(Text("So I took advantage of this competition to develop\nmy first Swift project")
                                    .font(.system(size: 25, weight: .bold))
                                    .multilineTextAlignment(.center)
                                    .fontWeight(.bold))
                            )
                        
                
                    }
                }
                
                
                Spacer().frame(height: 15)
                
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                            .frame(width: 357)
                            .frame(height: 140)
                            .opacity(0.75)
                        
                        
                        Text("My objective was to make an\napp to streamline ordering\nand checkout for faster lines")
                            .font(.system(size: 25, weight: .bold))
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.purple, .gray]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 340
                                )
                                .mask(Text("My objective was to make an\napp to streamline ordering\nand checkout for faster lines")
                                    .font(.system(size: 25, weight: .bold))
                                    .multilineTextAlignment(.center)
                                    .fontWeight(.bold))
                            )
                        
                
                    }
                }
                
                Spacer().frame(height: 40)
                
                HStack {
                    ZStack {
                        
                        Text("And so it was born...")
                            .font(.system(size: 35, weight: .bold))
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.white, .gray]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 340
                                )
                                .mask(Text("And so it was born...")
                                    .font(.system(size: 35, weight: .bold))
                                    .multilineTextAlignment(.center)
                                    .fontWeight(.bold))
                            )
                        
                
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
