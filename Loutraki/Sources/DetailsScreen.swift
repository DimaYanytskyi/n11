
import SwiftUI
import FirebaseAuth

struct DetailsScreen: View {
    let item: any PlaceItem
    @Environment(\.dismiss) private var dismiss
    @State private var isFavorite: Bool = false
    @State private var rating: Int = 0
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(.leftArrow)
                        .resizable()
                        .scaledToFit()
                }
                .frame(width: 24, height: 24)
                
                Text("Details")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
                
                Button {
                    FavoritesManager.shared.toggleFavorite(item)
                    isFavorite = FavoritesManager.shared.isFavorite(item)
                } label: {
                    Image(.heartIcon)
                        .resizable()
                        .scaledToFit()
                        .foregroundStyle(isFavorite ? .red : .white)
                }
                .frame(width: 24, height: 24)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            Text(item.name)
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.white)
                .appFont(size: 24, style: .bold)
                .padding(20)
                .background(Color.init(r: 115, g: 115, b: 115))
                .cornerRadius(30)
                .padding(.vertical, 20)
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 15) {
                    Text("Description")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.white)
                        .appFont(size: 16, style: .bold)
                    
                    Text("Address: \(item.address)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.white)
                        .appFont(size: 14, style: .regular)
                        .padding(.bottom, 10)
                    
                    Text(item.description)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(.white)
                        .appFont(size: 14, style: .regular)
                }
            }
            .padding(20)
            .background(Color.init(r: 47, g: 47, b: 47))
            .cornerRadius(30)
            
            VStack(spacing: 15) {
                Text("Rate this material")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .black)
                
                HStack(spacing: 18) {
                    ForEach(1...5, id: \.self) { starIndex in
                        Button {
                            rating = starIndex
                            RatingManager.shared.setRating(rating, for: item)
                        } label: {
                            Image(.star)
                                .resizable()
                                .scaledToFit()
                                .foregroundStyle(starIndex <= rating ? 
                                    Color(red: 255/255, green: 149/255, blue: 0/255) : 
                                    Color(red: 67/255, green: 67/255, blue: 67/255))
                        }
                    }
                }
            }
            .padding(20)
            .background(Color.init(r: 47, g: 47, b: 47))
            .cornerRadius(30)
            .padding(.top, 20)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 74)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .navigationBarHidden(true)
        .onAppear {
            isFavorite = FavoritesManager.shared.isFavorite(item)
            rating = RatingManager.shared.getRating(for: item)
        }
    }
}

#Preview {
    DetailsScreen(item: ThermalSpring.sampleData[0])
}
