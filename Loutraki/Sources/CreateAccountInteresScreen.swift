
import SwiftUI

struct CreateAccountInteresScreen: View {
    let onContinue: () -> Void
    let onBack: () -> Void
    @State private var selectedInterest: String = ""
    
    let interests = ["Thermal Springs", "Hotels", "Spa", "Beaches"]
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button {
                    onBack()
                } label: {
                    Image(.leftArrow)
                        .resizable()
                        .scaledToFit()
                }
                .frame(width: 24, height: 24)
                
                VStack(spacing: 10) {
                    Text("Create an Account")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .appFont(size: 18, style: .bold)
                    
                    Text("Step 3 / 3")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(Color.init(r: 170, g: 142, b: 68))
                        .appFont(size: 12, style: .semiBold)
                }
                .padding(.trailing, 24)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            Text("Choose an interesting topic for you")
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white.opacity(0.6))
                .appFont(size: 14, style: .semiBold)
                .padding(.top, 30)
            
            VStack(spacing: 15) {
                ForEach(interests, id: \.self) { interest in
                    InteresActionRow(
                        title: interest,
                        isSelected: selectedInterest == interest,
                        action: {
                            selectedInterest = interest
                        }
                    )
                }
            }
            .padding(.top, 30)
            
            Spacer()
            
            Button {
                UserDefaults.standard.set(selectedInterest, forKey: "selectedInterest")
                onContinue()
            } label: {
                Text("Continue")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
            }
            .padding(23)
            .background(Color.init(r: 170, g: 142, b: 68))
            .cornerRadius(60)
            
        }
        .padding(.horizontal, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
    }
}

#Preview {
    CreateAccountInteresScreen(onContinue: {}, onBack: {})
}

struct InteresActionRow: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.white)
                    .appFont(size: 16, style: .bold)
                    .padding(.trailing, 24)
                
                if isSelected {
                    Image(.mark)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                } else {
                    Circle()
                        .stroke(Color.white.opacity(0.3), lineWidth: 2)
                        .frame(width: 24, height: 24)
                }
            }
            .padding(14)
            .background(isSelected ? Color(r: 170, g: 142, b: 68) : Color(r: 24, g: 24, b: 24))
            .cornerRadius(100)
        }
        .buttonStyle(.plain)
    }
}
