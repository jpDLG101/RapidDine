import SwiftUI

struct registro: View {
    
    @State private var isFormPresented = false
    
    var body: some View {
        
        @Environment(\.horizontalSizeClass) var horizontalSizeClass
        @Environment(\.verticalSizeClass) var verticalSizeClass
        
        
        ScrollView(.vertical) {
            Spacer().frame(height: 45)
            VStack(alignment: .center, spacing: 0) {
                
                ZStack {
                    RoundedRectangle(cornerRadius: 35)
                        .fill(Color.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 175)
                        .opacity(0.75)
                    
                    Text("Elevate customer service with RapidDine")
                        .font(.system(size: 32, weight: .bold))
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding()
                        .overlay(
                            RadialGradient(
                                gradient: Gradient(colors: [.red, .orange]),
                                center: .center,
                                startRadius: 0,
                                endRadius: 215)
                            
                            .mask(Text("Elevate customer service with RapidDine")
                                .font(.system(size: 32, weight: .bold))
                                .multilineTextAlignment( .center)
                                .fontWeight(.bold)
                                .padding()
                            )
                        )

                }
            }
            
            .padding()
            
            
            Spacer().frame(height: 35)
            
            HStack{
                VStack {
                    
                    ZStack{
                        RoundedRectangle(cornerRadius: 35)
                            .fill(.white)
                            .frame(width: 200, height: 200)
                            .opacity(0.75)
                        Text("1. Register \nyour coffee \nshop")
                            .font(.system(size: 30, weight: .bold))
                            .offset(y: -40)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.blue, .white]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 215
                                )
                                .mask(Text("1. Register \nyour coffee \nshop")
                                    .font(.system(size: 30, weight: .bold))
                                    .offset(y: -40)
                                    .multilineTextAlignment(.center)
                                      
                                )
                            )
                        Image(systemName: "doc.text.fill")
                            .resizable()
                            .offset(y: 53)
                            .frame(width: 50, height: 65)
                            .foregroundColor(.blue)
                    }
                    
                    .offset(x: -70)
                    
                    Spacer().frame(height: 35)
                    
                    ZStack{
                        RoundedRectangle(cornerRadius: 35)
                            .fill(.white)
                            .frame(width: 200, height: 200)
                            .opacity(0.75)
                        Text("2. Add your \ndishes")
                            .font(.system(size: 30, weight: .bold))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .multilineTextAlignment(.center)
                            .offset(y: -40)
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.pink, .white]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 215
                                )
                                .mask(Text("2. Add your \ndishes")
                                    .offset(y: -40)
                                    .font(.system(size: 30, weight: .bold))
                                    .multilineTextAlignment(.center)
                                )
                                
                            )
                        Image(systemName: "rectangle.stack.fill.badge.plus")
                            .resizable()
                            .offset(y: 40)
                            .frame(width: 70, height: 60)
                            .foregroundColor(.pink)
                        
                    }
                    
                    
                    .offset(x: 70)
                    Spacer().frame(height: 35)
                    
                    ZStack{
                        RoundedRectangle(cornerRadius: 35)
                            .fill(.white)
                            .frame(width: 200, height: 200)
                            .opacity(0.75)
                        Text("3. Scan your \ncustomers' \nQRs")
                            .offset(y:-34)
                            .font(.system(size: 30, weight: .bold))
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .multilineTextAlignment(.center)
                            .overlay(
                                RadialGradient(
                                    gradient: Gradient(colors: [.purple, .gray]),
                                    center: .center,
                                    startRadius: 0,
                                    endRadius: 215
                                )
                                .mask(Text("3. Scan your \ncustomers' \nQRs")
                                    .font(.system(size: 30, weight: .bold))
                                    .offset(y:-34)
                                    .multilineTextAlignment(.center)
                                )
                            )
                        Image(systemName: "qrcode.viewfinder")
                            .resizable()
                            .offset(y: 55)
                            .frame(width: 65, height: 65)
                            .foregroundColor(.purple)
                    }
                    
                    .offset(x: -70)
                }
                
                
            }
            
            
            Spacer().frame(height: 65)
            
            Button(action: {
                isFormPresented = true
            }) {
                ZStack {
                    RoundedRectangle(cornerRadius: 35)
                        .fill(Color.white)
                        .frame(maxWidth: 220, maxHeight: .infinity)
                        .opacity(0.75)
                    
                    Text("Start")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(Color(red: 197/255, green: 76/255, blue: 9/255))
                }
            }
            .sheet(isPresented: $isFormPresented) {
                form()
            }
            
            Spacer().frame(height: 90)
            
        }
        
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(Color(red: 251/255, green: 130/255, blue: 55/255))
        .edgesIgnoringSafeArea(.all)
        
    }
    
    struct registro_Previews: PreviewProvider {
        static var previews: some View {
            registro()
        }
    }
}
