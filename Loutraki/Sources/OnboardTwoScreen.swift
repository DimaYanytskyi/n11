
import SwiftUI

struct OnboardTwoScreen: View {
    let onSkip: () -> Void
    let onNext: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            Text("Relax in World-Class Spas")
                .frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.white)
                .appFont(size: 30, style: .bold)
                .padding(.top, 12)
            
            Image(.onboardTwo)
                .resizable()
                .scaledToFit()
                .padding(.vertical, 30)
            
            Text("Unwind in modern wellness centers surrounded by stunning landscapes. Enjoy hydrotherapy, soothing massages, and holistic treatments. Find your perfect spa experience tailored just for you.")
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
                    .foregroundStyle(.white)
                
                RoundedRectangle(cornerRadius: 10)
                    .frame(width: 10, height: 4)
                    .foregroundStyle(.white.opacity(0.1))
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
                    onNext()
                } label: {
                    Text("Next")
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
    OnboardTwoScreen(onSkip: {}, onNext: {})
}
