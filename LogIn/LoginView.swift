import SwiftUI
import AVKit

struct LoginView: View {
    @Binding var user: User?
    @ObservedObject var localDatabase: LocalDatabase

    @State private var name: String = ""
    @State private var email: String = ""
    @State private var password: String = ""

    @State private var showFields: Bool = false
    @State private var hasAccount: Bool = true
    @State private var nameError: Bool = false
    @State private var emailError: Bool = false
    @State private var passwordError: Bool = false
    @State private var forgotPassword: Bool = false
    @State private var emailErrorColor: Color = .clear
    @State private var passwordErrorColor: Color = .clear
    @StateObject private var userObservable = UserObservable()
    @StateObject private var videoPlayerManager = VideoPlayerManager()


    var backgroundImage: Image
    var onLoginSuccess: ((User) -> Void)? = nil


    var body: some View {
        ScrollView(.vertical) {
            ZStack(alignment: .bottom) {
                backgroundImage
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: UIScreen.main.bounds.width)
                    .ignoresSafeArea(.all)
                    .offset(y: 100)
                    .frame(maxWidth: .infinity)

                RoundedRectangle(cornerRadius: 35)
                    .fill(Color("PrimaryButtonColor-1"))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .offset(y:-80)
                    .opacity(1)

                ZStack {
                    RoundedRectangle(cornerRadius: 35)
                        .fill(Color.white)
                        .frame(width: 380, height: 100)
                        .opacity(0.75)
                        .offset(y: -290)

                    Text("Welcome to RapidDine!")
                        .font(.system(size: 30, weight: .bold))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .multilineTextAlignment(.center)
                        .offset(y: -290)
                        .overlay(
                            RadialGradient(
                                gradient: Gradient(colors: [.orange, .red]),
                                center: .center,
                                startRadius: 0,
                                endRadius: 215
                            )
                            .mask(
                                Text("Welcome to RapidDine!")
                                    .offset(y: -290)
                                    .font(.system(size: 30, weight: .bold))
                                    .multilineTextAlignment(.center)
                            )
                        )

   
                }

            
                VStack {
                    Spacer()
                    if let videoURL = Bundle.main.url(forResource: "log", withExtension: "mp4") {
                        VideoPlayer(player: videoPlayerManager.player)
                            .onAppear {
                                videoPlayerManager.play(url: videoURL)
                            }
                            .frame(maxWidth: 223, maxHeight: 295)
                            .cornerRadius(35)
                            .padding()
                            .opacity(showFields ? 0 : 1)
                            .offset(y: -50)
                    } else {
                        Text("Error cargando el video.")
                    }
                    Spacer()
                }


                ZStack {
                    RoundedRectangle(cornerRadius: 35)
                        .fill(.white)
                        .frame(width: 380, height: 100)
                        .opacity(0.75)
                        .offset(y: 185)
                    Text("Login or register below \nto get started")
                        .font(.system(size: 30, weight: .bold))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .multilineTextAlignment(.center)
                        .offset(y: 185)
                        .overlay(
                            RadialGradient(
                                gradient: Gradient(colors: [.orange, .red]),
                                center: .center,
                                startRadius: 0,
                                endRadius: 215
                            )
                            .mask(Text("Login or register below \nto get started ")
                                .offset(y: 185)
                                .font(.system(size: 30, weight: .bold))
                                .multilineTextAlignment(.center)
                            )
                        )
                }

                VStack(spacing: 0) {
                    Spacer()
                    Color.white
                        .frame(width: 55, height: 5, alignment: .center)
                        .cornerRadius(3)
                        .padding(.bottom, 12)

                    VStack(alignment: .leading, spacing: 8) {
                        Text(forgotPassword ? "Reset Password" : (hasAccount ? "Login" : "Register"))
                            .font(.system(size: 25, weight: .bold))
                            .foregroundColor(Color("PrimaryTextColor"))

                        Text(forgotPassword ? "Enter email to reset" : (hasAccount ? "Sign in to your account" : " Create an account"))
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(Color("SecondaryTextColor"))
                            .padding(.bottom, 30)

                        if !hasAccount {
                            Text("YOUR NAME")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color("SecondaryTextColor"))

                            NameField(name: $name, error: nameError)
                                .padding(.bottom, 20)
                        }

                        Text("YOUR EMAIL")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(Color("SecondaryTextColor"))

                        EmailField(email: $email, error: emailError)
                            .padding(.bottom, 20)

                        if !forgotPassword {
                            Text("YOUR PASSWORD")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(Color("SecondaryTextColor"))

                            PasswordField(password: $password, error: passwordError)
                        }

                        if hasAccount {
                            Button(action: {
                                withAnimation(.easeInOut) {
                                    forgotPassword.toggle()
                                }
                            }, label: {
                                Text(forgotPassword ? "Back to login": "Forgot Password?")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(Color("PrimaryButtonTextColor"))
                            }).padding(.vertical, 16)
                        }

                        Button(action: {
                            withAnimation(.easeInOut) {
                                forgotPassword = false
                                hasAccount.toggle()

                                nameError = false
                                emailError = false
                                passwordError = false
                            }
                        }, label: {
                            Text(hasAccount ? "Create an account" : "I have an account")
                                .font(.system(size: 16, weight: .bold))
                                .frame(maxWidth: .infinity)
                                .foregroundColor(Color("PrimaryButtonTextColor"))
                        }).padding(.top, 50)
                        .padding(.bottom, 16)
                    }
                    .padding(.all, 20)
                    .background(Color("BackgroundColor"))
                }.offset(x: 0, y: showFields ? -40 : UIScreen.main.bounds.height)

                VStack {
                    Spacer()
                    Button(action: {
                        if !showFields {
                            withAnimation(.easeInOut) {
                                showFields = true
                            }
                        } else {
                            submitForm()
                        }
                    }, label: {
                        Text(showFields ? (forgotPassword ? "Send reset email" : (hasAccount ? "Login" : "Register")) : "Sign in to your account")
                            .font(.system(size: 16, weight: .bold))
                            .padding(.vertical, 15)
                            .frame(maxWidth: .infinity)
                            .foregroundColor(showFields ? Color.white : Color("PrimaryButtonTextColor"))
                            .background(showFields ? Color("PrimaryButtonColor") : Color("PrimaryColorFlipped"))
                    }).background(Color("BackgroundColor"))
                }
                
                .edgesIgnoringSafeArea(.vertical)
            }
        }
    }

    func submitForm() {
        if forgotPassword {
            emailError = !isEmailValid(email)

            if emailError {
                return
            }


        } else if hasAccount {
            emailError = !isEmailValid(email)
            passwordError = password == ""

            if emailError || passwordError {
                return
            }

            guard let existingUser = localDatabase.getUserData(email: email), existingUser.password == password else {
                print("Invalid email or password")
                return
            }

            userObservable.user = User(name: existingUser.name, email: existingUser.email)
            print("Handling login... (implemented)")

            if let user = userObservable.user {
                onLoginSuccess?(user)
            }

        } else {
            nameError = name == ""
            emailError = !isEmailValid(email)
            passwordError = password == ""

            if nameError || emailError || passwordError {
                return
            }

            let newUser = UserData(name: name, email: email, password: password)
            localDatabase.saveUserData(user: newUser)

            userObservable.user = User(name: newUser.name, email: newUser.email)
            print("Handling registration... (not implemented yet)")
        }
    }

    func isEmailValid(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView(user: .constant(nil), localDatabase: LocalDatabase.shared, backgroundImage: Image("login_background"))
    }
}

struct User {
    var name: String
    var email: String
}

struct UserData: Codable {
    var name: String
    var email: String
    var password: String
}
