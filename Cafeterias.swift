import SwiftUI

struct Cafeterias: View {
    
    @State private var seisDigitosAlert = false
    @State private var sixDigitCode: String = ""
    

    
    var name: String
    
    var body: some View {
        ScrollView(.vertical) {
            VStack {
                Spacer().frame(height: 10)
                HStack {
                    Button(action: {
                        seisDigitosAlert.toggle()
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 25))
                            .foregroundColor(Color.white)
                    }
                    .alert("Here you will add your favorite coffee shops in the future", isPresented: $seisDigitosAlert) {
                        TextField("Coming soon", text: $sixDigitCode)
                        Button("Yay!", action: {
                        })
                        Button("Cancel", role: .cancel) {}
                    }
                    
                    Text("What are we eating today \(name)?")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(Color.white)
                        .multilineTextAlignment(.center)
                        .padding()
                        .frame(maxWidth: .infinity)
                    
                    Button(action: {
                        print("-")
                    }) {
                        Text("Edit")
                            .font(.system(size: 20))
                            .foregroundColor(Color.white)
                    }
                }
                .padding()
                
                HStack {
                    CafeButton(name: "Cafe Prepa\nAnáhuac Toluca", imageName: "Cafe1", destination: MainView())
                    CafeButton(name: "Caffè Macs Apple Park", imageName: "cafe2", destination: MainView_AP())
                }
                
                Spacer().frame(height: 10)
            
            }
            .padding()

        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding()
        .background(Color(red: 251/255, green: 130/255, blue: 55/255))
        .edgesIgnoringSafeArea(.all)

        }
    }

    struct CafeButton<Destination: View>: View {
        var name: String
        var imageName: String
        var destination: Destination
        
        @State private var isSheetActive = false
        
        var body: some View {
            Button(action: {
                self.isSheetActive = true
            }) {
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                            .frame(width: 175, height: 175)
                            .opacity(0.75)
                        
                        Text(name)
                            .foregroundColor(Color(red: 94/255, green: 94/255, blue: 94/255))
                            .font(.system(size: 20, weight: .bold))
                            .multilineTextAlignment(.center)
                            .offset(y: -47)
                        
                        Image(imageName)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 175, height: 100)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .offset(y: 39)
                    }
                }
            }
            .sheet(isPresented: $isSheetActive) {
                NavigationView {
                    self.destination
                        .navigationBarItems(
                            leading: Button(action: {
                                self.isSheetActive = false
                            }) {
                                Text("Exit")
                                    .font(.system(size: 20))
                                    .foregroundColor(Color(red: 251/255, green: 130/255, blue: 55/255))
                            }
                        )
                }
            }
        }
    }
