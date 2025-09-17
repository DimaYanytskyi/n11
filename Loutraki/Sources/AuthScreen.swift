
import SwiftUI

struct AuthScreen: View {
    @State private var email = ""
    @State private var name = ""
    @State private var password = ""
    
    @State private var isNotificationShown = false
    @State private var isAlertShown = false
    @State private var isAuth: Bool = false
    @ObservedObject var viewModel: AuthMain
    @State private var isRegistration = false
    
    var body: some View {
        if isAuth {
            authorisationView
                .alert(isPresented: $isAlertShown) {
                    Alert(
                        title: Text("Error"),
                        message: Text(viewModel.text),
                        dismissButton: .cancel()
                    )
                }
        } else {
            registrationView
                .alert(isPresented: $isNotificationShown) {
                    Alert(
                        title: Text("Error"),
                        message: Text("Please ensure your email address is valid and not empty, your password is at least 6 characters long, and your confirmation password matches your password."),
                        dismissButton: .cancel()
                    )
                }
        }
    }
    
    var authorisationView: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Log in to your account")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            Text("Please fill in the fields below")
                .appFont(size: 14, style: .semiBold)
                .foregroundStyle(.white.opacity(0.6))
                .multilineTextAlignment(.center)
                .padding(.top, 30)
            
            TextField("", text: $email, prompt:
                        Text("Enter User Name")
                .font(.custom("Gilroy-SemiBold", size: 16))
                .foregroundColor(.white.opacity(0.5))
            )
            .appFont(size: 16, style: .semiBold)
            .foregroundColor(.white)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .padding(20)
            .background(!email.isEmpty
                        ? Color.init(r: 12, g: 12, b: 12)
                        : Color.init(r: 24, g: 24, b: 24)
            )
            .cornerRadius(100)
            .padding(.top, 15)
            
            SecureField("", text: $password, prompt:
                            Text("Enter Password")
                .font(.custom("Gilroy-SemiBold", size: 16))
                .foregroundColor(.white.opacity(0.5))
            )
            .appFont(size: 16, style: .semiBold)
            .foregroundColor(.white)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .padding(20)
            .background(!password.isEmpty
                        ? Color.init(r: 12, g: 12, b: 12)
                        : Color.init(r: 24, g: 24, b: 24)
            )
            .cornerRadius(100)
            .padding(.top, 20)
            
            Button {
                if !email.isEmpty && !password.isEmpty {
                    Task {
                        do {
                            try await viewModel.signIn(email: email, password: password)
                            if !viewModel.text.isEmpty {
                                isAlertShown = true
                            }
                        } catch {
                            isAlertShown = true
                        }
                    }
                }
            } label: {
                Text("Log In")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
            }
            .padding(23)
            .background(Color.init(r: 170, g: 142, b: 68))
            .cornerRadius(60)
            .padding(.top, 30)
            
            Button(action: {
                isAuth = false
            }, label: {
                HStack(spacing: 4) {
                    Text("Still no account?")
                        .appFont(size: 12, style: .regular)
                        .foregroundColor(.white)
                    
                    Text("Sign up")
                        .appFont(size: 12, style: .bold)
                        .foregroundColor(Color.init(r: 255, g: 234, b: 0))
                }
            })
            .padding(.top, 30)
            
            Spacer()
            
            Button {
                Task {
                    await viewModel.signInAnonymously()
                }
            } label: {
                Text("Continue as Guest")
                    .frame(maxWidth: .infinity)
                    .appFont(size: 18, style: .bold)
                    .foregroundStyle(.white)
                    .padding(.vertical, 20)
            }
            .background(Color.init(r: 21, g: 21, b: 21))
            .overlay(
                RoundedRectangle(cornerRadius: 100)
                    .stroke(.white, lineWidth: 0.2)
            )
            .clipShape(RoundedRectangle(cornerRadius: 100))
            .padding(.horizontal, -20)
        }
        .padding(.horizontal, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .navigationBarBackButtonHidden(true)
    }
    
    var registrationView: some View {
        VStack(spacing: 0) {
            HStack {
                VStack(spacing: 10) {
                    Text("Create an Account")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .appFont(size: 18, style: .bold)
                    
                    Text("Step 1 / 3")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(Color.init(r: 170, g: 142, b: 68))
                        .appFont(size: 12, style: .semiBold)
                }
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            Text("Please fill in the fields below")
                .appFont(size: 14, style: .semiBold)
                .foregroundStyle(.white.opacity(0.6))
                .multilineTextAlignment(.center)
                .padding(.top, 30)
            
            TextField("", text: $name, prompt:
                        Text("Enter User Name")
                .font(.custom("Gilroy-SemiBold", size: 16))
                .foregroundColor(.white.opacity(0.5))
            )
            .appFont(size: 16, style: .semiBold)
            .foregroundColor(.white)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .padding(20)
            .background(!name.isEmpty
                        ? Color.init(r: 12, g: 12, b: 12)
                        : Color.init(r: 24, g: 24, b: 24)
            )
            .cornerRadius(100)
            .padding(.top, 15)
                
            TextField("", text: $email, prompt:
                        Text("Enter Email")
                .font(.custom("Gilroy-SemiBold", size: 16))
                .foregroundColor(.white.opacity(0.5))
            )
            .appFont(size: 16, style: .semiBold)
            .foregroundColor(.white)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .padding(20)
            .background(!email.isEmpty
                        ? Color.init(r: 12, g: 12, b: 12)
                        : Color.init(r: 24, g: 24, b: 24)
            )
            .cornerRadius(100)
            .padding(.top, 20)
                
            SecureField("", text: $password, prompt:
                            Text("Enter Password")
                .font(.custom("Gilroy-SemiBold", size: 16))
                .foregroundColor(.white.opacity(0.5))
            )
            .appFont(size: 16, style: .semiBold)
            .foregroundColor(.white)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .padding(20)
            .background(!password.isEmpty
                        ? Color.init(r: 12, g: 12, b: 12)
                        : Color.init(r: 24, g: 24, b: 24)
            )
            .cornerRadius(100)
            .padding(.top, 20)
                
            Button {
                if !name.isEmpty && !password.isEmpty && !email.isEmpty {
                    if isValid {
                        Task {
                            do {
                                try await viewModel.createUser(withEmail: email, password: password, name: name)
                                if !viewModel.text.isEmpty {
                                    isAlertShown = true
                                }
                            } catch {
                                isAlertShown = true
                            }
                        }
                    } else {
                        isNotificationShown.toggle()
                    }
                }
            } label: {
                Text("Continue")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
            }
            .padding(23)
            .background(Color.init(r: 170, g: 142, b: 68))
            .cornerRadius(60)
            .padding(.top, 30)
                
            Button(action: {
                isAuth = true
            }, label: {
                HStack(spacing: 4) {
                    Text("Already have an account?")
                        .appFont(size: 12, style: .regular)
                        .foregroundColor(.white)
                    
                    Text("Sign in")
                        .appFont(size: 12, style: .bold)
                        .foregroundColor(Color.init(r: 255, g: 234, b: 0))
                }
            })
            .padding(.top, 30)
                
            Spacer()
            
            Button {
                Task {
                    await viewModel.signInAnonymously()
                }
            } label: {
                Text("Continue as Guest")
                    .frame(maxWidth: .infinity)
                    .appFont(size: 18, style: .bold)
                    .foregroundStyle(.white)
                    .padding(.vertical, 20)
            }
            .background(Color.init(r: 21, g: 21, b: 21))
            .overlay(
                RoundedRectangle(cornerRadius: 100)
                    .stroke(.white, lineWidth: 0.2)
            )
            .clipShape(RoundedRectangle(cornerRadius: 100))
            .padding(.horizontal, -20)
        }
        .padding(.horizontal, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    AuthScreen(viewModel: .init())
}

protocol AuthProtocol {
    var isValid: Bool { get }
}


extension AuthScreen: AuthProtocol {
    var isValid: Bool {
        return !name.isEmpty
        && !password.isEmpty
        && password.count > 5
    }
}
