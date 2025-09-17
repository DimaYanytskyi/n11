
import SwiftUI
import FirebaseAuth

struct RootViewController: View {
    @StateObject private var authViewModel = AuthMain()
    @State private var isOnboardingCompleted = false
    
    var body: some View {
        Group {
            if !isOnboardingCompleted {
                OnboardingView(isOnboardingCompleted: $isOnboardingCompleted)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.init(r: 21, g: 21, b: 21))
            } else if authViewModel.userSession != nil {
                if authViewModel.isRegistration {
                    RegistrationView(authViewModel: authViewModel)
                } else {
                    MainTabBarController(authManager: authViewModel)
                }
            } else {
                AuthScreen(viewModel: authViewModel)
            }
        }
        .onAppear {
            checkOnboardingStatus()
        }
        .onReceive(authViewModel.$userSession) { userSession in
            print("\(userSession?.uid ?? "nil")")
        }
    }
    
    private func checkOnboardingStatus() {
        isOnboardingCompleted = UserDefaults.standard.bool(forKey: "isOnboardingCompleted")
    }
}

struct OnboardingView: View {
    @Binding var isOnboardingCompleted: Bool
    @State private var currentPage = 0
    
    var body: some View {
        TabView(selection: $currentPage) {
            OnboardOneScreen(
                onSkip: completeOnboarding,
                onNext: { currentPage = 1 }
            )
            .tag(0)
            
            OnboardTwoScreen(
                onSkip: completeOnboarding,
                onNext: { currentPage = 2 }
            )
            .tag(1)
            
            OnboardTreeScreen(
                onSkip: completeOnboarding,
                onContinue: completeOnboarding
            )
            .tag(2)
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
    }
    
    private func completeOnboarding() {
        UserDefaults.standard.set(true, forKey: "isOnboardingCompleted")
        isOnboardingCompleted = true
    }
}

struct RegistrationView: View {
    @ObservedObject var authViewModel: AuthMain
    @State private var currentStep = 0
    
    var body: some View {
        NavigationView {
            Group {
                switch currentStep {
                case 0:
                    CreateAccountIconScreen(
                        onContinue: { currentStep = 1 },
                        onBack: {}
                    )
                case 1:
                    CreateAccountInteresScreen(
                        onContinue: { currentStep = 2 },
                        onBack: { currentStep = 0 }
                    )
                case 2:
                    GreetingView(authViewModel: authViewModel)
                default:
                    EmptyView()
                }
            }
        }
        .navigationBarHidden(true)
    }
}

struct GreetingView: View {
    @ObservedObject var authViewModel: AuthMain
    
    var body: some View {
        GreetingScreen(onContinue: {
            withAnimation(.easeInOut(duration: 0.3)) {
                authViewModel.isRegistration = false
            }
        })
        .environmentObject(authViewModel)
    }
}

#Preview {
    RootViewController()
}
