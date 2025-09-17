
import SwiftUI

struct MainTabBarController: View {
    @ObservedObject var authManager: AuthMain
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            Group {
                switch selectedTab {
                case 0:
                    NavigationView {
                        MainScreen()
                            .environmentObject(authManager)
                    }
                case 1:
                    NavigationView {
                        MapScreen()
                            .environmentObject(authManager)
                    }
                case 2:
                    NavigationView {
                        FavoritesScreen()
                            .environmentObject(authManager)
                    }
                case 3:
                    NavigationView {
                        ProfileScreen()
                            .environmentObject(authManager)
                    }
                default:
                    NavigationView {
                        MainScreen()
                            .environmentObject(authManager)
                    }
                }
            }
            
            VStack {
                Spacer()
                
                HStack(spacing: 0) {
                    TabBarButton(
                        icon: .tabHome,
                        isSelected: selectedTab == 0,
                        action: { selectedTab = 0 }
                    )
                    
                    TabBarButton(
                        icon: .tabMaping,
                        isSelected: selectedTab == 1,
                        action: { selectedTab = 1 }
                    )
                    
                    TabBarButton(
                        icon: .tabFavourite,
                        isSelected: selectedTab == 2,
                        action: { selectedTab = 2 }
                    )
                    
                    TabBarButton(
                        icon: .tabUser,
                        isSelected: selectedTab == 3,
                        action: { selectedTab = 3 }
                    )
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
                .background(Color.init(r: 44, g: 43, b: 43))
                .cornerRadius(40)
                .padding(.horizontal, 20)
            }
        }
        .accentColor(Color.init(r: 179, g: 123, b: 64))
    }
}

struct TabBarButton: View {
    let icon: ImageResource
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(icon)
                .resizable()
                .scaledToFit()
                .foregroundColor(isSelected ? Color.init(r: 179, g: 123, b: 64) : .white)
                .frame(maxWidth: .infinity)
                .frame(height: 40)
        }
    }
}

#Preview {
    MainTabBarController(authManager: AuthMain())
}
