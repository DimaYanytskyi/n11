
import SwiftUI

struct ProfileScreen: View {
    @EnvironmentObject var authManager: AuthMain
    @State var isOn: Bool = true
    @State private var selectedIcon: String = "man"
    @State private var selectedInterest: String = "Hotels"
    @State private var isAlertPresent = false
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Profile")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            Image(selectedIcon)
                .resizable()
                .scaledToFit()
                .padding(.horizontal, 86)
                .padding(.top, 30)
            
            Text(authManager.currentuser?.name ?? "Username")
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white)
                .appFont(size: 30, style: .bold)
                .padding(.vertical, 15)
            
            Text("Interest: \(selectedInterest)")
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white.opacity(0.5))
                .appFont(size: 14, style: .regular)
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    Button {
                        
                    } label: {
                        Text("Notifications")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundStyle(.white)
                            .appFont(size: 16, style: .bold)
                            .padding(.trailing, 24)
                        
                        Toggle(isOn: $isOn) {
                            
                        }
                        .toggleStyle(SwitchToggleStyle(tint: .init(r: 48, g: 76, b: 128)))
                    }
                    .padding(14)
                    .background(Color(r: 30, g: 30, b: 30))
                    .cornerRadius(100)
                    
                    
                    NavigationLink(destination: SupportScreen()) {
                        HStack {
                            Text("Support")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .foregroundStyle(.white)
                                .appFont(size: 16, style: .bold)
                                .padding(.trailing, 24)
                            
                            Image(.rightArrow)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 24, height: 24)
                        }
                        .padding(14)
                        .background(Color(r: 30, g: 30, b: 30))
                        .cornerRadius(100)
                    }
                    .buttonStyle(.plain)
                    
                    SettingsActionRow(title: "Log Out") {
                        signOut()
                    }
                    
                    SettingsActionRow(title: "Delete Account") {
                        isAlertPresent = true
                    }
                    .alert("Are you sure?", isPresented: $isAlertPresent) {
                        Button("Delete", role: .destructive) {
                            deleteAccount()
                        }
                        Button("Cancel", role: .cancel) {
                            
                        }
                    } message: {
                        Text("Are you sure you want to delete the account?")
                    }
                }
                .padding(.vertical, 30)
            }
            
        }
        .padding(.horizontal, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .onAppear {
            loadUserData()
        }
    }
    
    private func loadUserData() {
        selectedIcon = UserDefaults.standard.string(forKey: "selectedIcon") ?? "man"
        selectedInterest = UserDefaults.standard.string(forKey: "selectedInterest") ?? "Hotels"
    }
    
    private func signOut() {
        UserDefaults.standard.removeObject(forKey: "selectedIcon")
        UserDefaults.standard.removeObject(forKey: "selectedInterest")
        UserDefaults.standard.removeObject(forKey: "isOnboardingCompleted")
        
        authManager.signOut()
    }
    
    private func deleteAccount() {
        UserDefaults.standard.removeObject(forKey: "selectedIcon")
        UserDefaults.standard.removeObject(forKey: "selectedInterest")
        UserDefaults.standard.removeObject(forKey: "isOnboardingCompleted")
        
        authManager.deleteUserAccount { result in
            DispatchQueue.main.async {
                switch result {
                case .success():
                    self.authManager.userSession = nil
                    self.authManager.currentuser = nil
                    self.authManager.isRegistration = false
                case .failure(let error):
                    print("\(error)")
                }
            }
        }
    }
}

#Preview {
    ProfileScreen()
}


struct SettingsActionRow: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.white)
                    .appFont(size: 16, style: .bold)
                    .padding(.trailing, 24)
                
                Image(.rightArrow)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
            }
            .padding(14)
            .background(Color(r: 30, g: 30, b: 30))
            .cornerRadius(100)
        }
        .buttonStyle(.plain)
    }
}
