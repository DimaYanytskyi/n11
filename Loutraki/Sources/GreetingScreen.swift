
import SwiftUI

struct GreetingScreen: View {
    let onContinue: () -> Void
    @EnvironmentObject var authManager: AuthMain
    @State private var selectedIcon: String = "man"
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Greetings!")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            Text("You can now use the app. Receive notifications and send messages")
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.6))
                .appFont(size: 14, style: .semiBold)
                .padding(.vertical, 30)
            
            Image(selectedIcon)
                .resizable()
                .scaledToFit()
                .padding(.horizontal, 80)
            
            Text(authManager.currentuser?.name ?? "Username")
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white)
                .appFont(size: 30, style: .bold)
                .padding(.top, 20)
            
            Spacer()

            Text("Or tap anywhere on the screen")
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.6))
                .appFont(size: 12, style: .semiBold)
                .padding(.bottom, 24)
            
        }
        .padding(.horizontal, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .onTapGesture {
            onContinue()
        }
        .onAppear {
            loadUserData()
        }
    }
    
    private func loadUserData() {
        selectedIcon = UserDefaults.standard.string(forKey: "selectedIcon") ?? "man"
    }
}

#Preview {
    GreetingScreen(onContinue: {})
}
