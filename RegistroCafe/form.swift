import SwiftUI

struct form: View {
    @Environment(\.presentationMode) var presentationMode
    
    @State private var cafeName = ""
    @State private var selectedImage: String = ""
    @State private var isConfirmationSheetPresented = false
    

    var body: some View {
        ScrollView(.vertical) {
            VStack(alignment: .center, spacing: 0) {
                HStack(spacing: 0) {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        ZStack {
                            HStack {
                                Image(systemName: "chevron.left")
                                    .foregroundColor(.white)
                                Text("Back")
                                    .font(.system(size: 20))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    Spacer()
                }
                
                Spacer().frame(height: 25)
                
                ZStack {
                    RoundedRectangle(cornerRadius: 35)
                        .fill(Color.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 175)
                        .opacity(0.75)
                    
                    Text("Let's start by registering your business")
                        .font(.system(size: 32, weight: .bold))
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding()
                        .overlay(
                            RadialGradient(
                                gradient: Gradient(colors: [.red, .orange]),
                                center: .center,
                                startRadius: 0,
                                endRadius: 215
                            )
                            .mask(Text("Let's start by registering your business")
                                .font(.system(size: 32, weight: .bold))
                                .multilineTextAlignment(.center)
                                .fontWeight(.bold)
                                .padding()
                            )
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 35))
                }
            }
            .padding()
            
            Spacer().frame(height: 25)
            
            HStack {
                VStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 35)
                            .fill(.white)
                            .frame(width: .infinity, height: .infinity)
                            .opacity(0.75)
                        
                        VStack(spacing: -20) {
                            Text("1. Business name")
                                .font(.system(size: 30, weight: .bold))
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .padding()
                                .overlay(
                                    RadialGradient(
                                        gradient: Gradient(colors: [.blue, .white]),
                                        center: .center,
                                        startRadius: 0,
                                        endRadius: 215
                                    )
                                    .mask(Text("1. Business name")
                                        .font(.system(size: 30, weight: .bold))
                                        .multilineTextAlignment(.center)
                                    )
                                )
                            
                            TextField("Enter business name", text: $cafeName)
                                .padding()
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                        }
                    }
                    
                    Spacer().frame(height: 25)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 35)
                            .fill(.white)
                            .frame(width: .infinity, height: .infinity)
                            .opacity(0.75)
                        
                        VStack(spacing: -20) {
                            Text("2. Business cover")
                                .font(.system(size: 30, weight: .bold))
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .padding()
                                .overlay(
                                    RadialGradient(
                                        gradient: Gradient(colors: [.pink, .white]),
                                        center: .center,
                                        startRadius: 0,
                                        endRadius: 280
                                    )
                                    .mask(Text("2. Business cover")
                                        .font(.system(size: 30, weight: .bold))
                                        .multilineTextAlignment(.center)
                                    )
                                )
                            
                            Text("Soon custom covers!")
                                .font(.system(size: 15, weight: .bold))
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .padding()
                                .offset(y:-13)
                                .overlay(
                                    RadialGradient(
                                        gradient: Gradient(colors: [.pink, .white]),
                                        center: .center,
                                        startRadius: 0,
                                        endRadius: 280
                                    )
                                    .mask(Text("Soon custom covers!")
                                        .font(.system(size: 15, weight: .bold))
                                        .multilineTextAlignment(.center)
                                        .offset(y:-13)
                                    )
                                )
                            
                            HStack {
                                Button(action: {
                                    selectedImage = "default1"
                                }) {
                                    VStack {
                                        Image("default1")
                                            .resizable()
                                            .frame(width: 95, height: 95)
                                            .clipShape(RoundedRectangle(cornerRadius: 15))
                                            .blur(radius: selectedImage == "default1" ? 1 : 0)
                                        
                                        if selectedImage == "default1" {
                                            Image(systemName: "checkmark.circle")
                                                .resizable()
                                                .frame(width: 30, height: 30)
                                                .foregroundColor(.green)
                                                .offset(y: -70)
                                        }
                                    }
                                }
                                
                                Button(action: {
                                    selectedImage = "default2"
                                }) {
                                    VStack {
                                        Image("default2")
                                            .resizable()
                                            .frame(width: 95, height: 95)
                                            .clipShape(RoundedRectangle(cornerRadius: 15))
                                            .blur(radius: selectedImage == "default2" ? 1 : 0)

                                        
                                        if selectedImage == "default2" {
                                            Image(systemName: "checkmark.circle")
                                                .resizable()
                                                .frame(width: 30, height: 30)
                                                .foregroundColor(.green)
                                                .offset(y: -70)
                                        }
                                    }
                                    
                                }
                                Button(action: {
                                    selectedImage = "default3"
                                }) {
                                    VStack {
                                        Image("default3")
                                            .resizable()
                                            .frame(width: 95, height: 95)
                                            .clipShape(RoundedRectangle(cornerRadius: 15))
                                            .blur(radius: selectedImage == "default3" ? 1 : 0)

                                        
                                        if selectedImage == "default3" {
                                            Image(systemName: "checkmark.circle")
                                                .resizable()
                                                .frame(width: 30, height: 30)
                                                .foregroundColor(.green)
                                                .offset(y: -70)
                                        }
                                    }
                                }
                                
                            }
                            .padding()
                        }
                    }
                    

                    
                    Spacer().frame(height: 25)
                    
                    NavigationLink(destination: HomeView(), isActive: $isConfirmationSheetPresented) {
                        EmptyView()
                    }
                    
                    Button(action: {
                        isConfirmationSheetPresented.toggle()
                    }) {
                        Text("Register")
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 25)
                                    .fill(Color.white)
                                    .opacity(0.75)
                            )
                            .foregroundColor(Color(red: 197/255, green: 76/255, blue: 9/255))
                    }
                    .sheet(isPresented: $isConfirmationSheetPresented) {
                        ConfirmationSheet(cafeName: cafeName, selectedImage: selectedImage)
                    
                
                    

                    }
                    .foregroundColor(Color(red: 197/255, green: 76/255, blue: 9/255))
                    .navigationBarHidden(true)
                }

            }
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(Color(red: 251/255, green: 130/255, blue: 55/255))
        .edgesIgnoringSafeArea(.all)
    }

}

struct form_Previews: PreviewProvider {
    static var previews: some View {
        form()
    }
}


