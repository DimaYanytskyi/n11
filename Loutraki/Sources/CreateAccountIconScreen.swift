
import SwiftUI

struct CreateAccountIconScreen: View {
    let onContinue: () -> Void
    let onBack: () -> Void
    @State private var selectedIcon: String = "man"
    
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
                    
                    Text("Step 2 / 3")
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
            
            Text("Please choose your avatar")
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white.opacity(0.6))
                .appFont(size: 14, style: .semiBold)
                .padding(.top, 30)
            
            HStack(spacing: 30) {
                Button {
                    selectedIcon = "man"
                } label: {
                    Image(.man)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .overlay(
                            RoundedRectangle(cornerRadius: 40)
                                .stroke(selectedIcon == "man" ? Color.init(r: 170, g: 142, b: 68) : Color.clear, lineWidth: 3)
                        )
                }
                
                Button {
                    selectedIcon = "woman"
                } label: {
                    Image(.woman)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 80, height: 80)
                        .overlay(
                            RoundedRectangle(cornerRadius: 40)
                                .stroke(selectedIcon == "woman" ? Color.init(r: 170, g: 142, b: 68) : Color.clear, lineWidth: 3)
                        )
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 30)
            
            Spacer()
            
            Button {
                UserDefaults.standard.set(selectedIcon, forKey: "selectedIcon")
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
    CreateAccountIconScreen(onContinue: {}, onBack: {})
}
