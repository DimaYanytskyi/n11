
import SwiftUI
import FirebaseAuth

struct FavoritesScreen: View {
    @State private var favoriteKeys: [String] = []
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Favorites")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            Text("You've added to Favorites")
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white)
                .appFont(size: 14, style: .regular)
                .padding(.top, 30)
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    ForEach(favoriteKeys, id: \.self) { key in
                        if let item = findItem(for: key) {
                            NavigationLink(destination: DetailsScreen(item: item)) {
                                FavoritesActionRowView(title: displayTitle(from: key))
                            }
                        }
                    }
                }
                .padding(.vertical, 30)
            }
            
        }
        .padding(.horizontal, 40)
        .padding(.bottom, 74)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .onAppear {
            favoriteKeys = FavoritesManager.shared.favoriteKeysForCurrentUser()
        }
    }
    
    private func displayTitle(from key: String) -> String {
        let parts = key.split(separator: "|", maxSplits: 2, omittingEmptySubsequences: false)
        if parts.count >= 2 { return String(parts[1]) }
        return key
    }
    
    private func findItem(for key: String) -> (any PlaceItem)? {
        let parts = key.split(separator: "|", maxSplits: 2, omittingEmptySubsequences: false)
        guard parts.count >= 3 else { return nil }
        
        let typeName = String(parts[0])
        let name = String(parts[1])
        let address = String(parts[2])
        
        let allItems: [any PlaceItem] = ThermalSpring.sampleData + Hotel.sampleData + Spa.sampleData + Beach.sampleData
        
        return allItems.first { item in
            String(describing: type(of: item)) == typeName &&
            item.name == name &&
            item.address == address
        }
    }
    
}

#Preview {
    FavoritesScreen()
}

struct FavoritesActionRowView: View {
    let title: String
    
    var body: some View {
        HStack {
            Text(title)
                .frame(maxWidth: .infinity, alignment: .leading)
                .multilineTextAlignment(.leading)
                .foregroundStyle(.white)
                .appFont(size: 16, style: .bold)
                .padding(.trailing, 24)
            
            Image(.rightMark)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
        }
        .padding(20)
        .background(Color(r: 170, g: 142, b: 68))
        .cornerRadius(20)
    }
}
