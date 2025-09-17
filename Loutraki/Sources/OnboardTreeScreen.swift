
import SwiftUI

struct OnboardTreeScreen: View {
    let onSkip: () -> Void
    let onContinue: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            Text("Embrace \nthe Sea & Sun")
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.white)
                .appFont(size: 30, style: .bold)
                .padding(.top, 12)
            
            Image(.onboardTree)
                .resizable()
                .scaledToFit()
                .padding(.vertical, 30)
            
            Text("Walk along crystal-clear beaches on the Gulf of Corinth. Swim, dine, and relax by the seaside. Loutraki is where nature, health, and leisure come together.")
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.white)
                .appFont(size: 14, style: .medium)
            
            Spacer()
            
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 10, height: 4)
                    .foregroundStyle(.white.opacity(0.1))
                
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 10, height: 4)
                    .foregroundStyle(.white.opacity(0.1))
                
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 10, height: 4)
                    .foregroundStyle(.white)
            }
            
            HStack(spacing: 16) {
                Button {
                    onSkip()
                } label: {
                    Text("Skip")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .appFont(size: 18, style: .bold)
                }
                .padding(23)
                .background(.clear)
                .cornerRadius(60)
                
                Button {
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
            .padding(.bottom, 10)
            .padding(.top, 18)
        }
        .padding(.horizontal, 20)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
    }
}

#Preview {
    OnboardTreeScreen(onSkip: {}, onContinue: {})
}
