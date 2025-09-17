
import SwiftUI

struct NotificaionsScreen: View {
    @Environment(\.dismiss) private var dismiss
    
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
                
                Text("Notificaions")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
                    .padding(.trailing, 24)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            Text("There's nothing here yet")
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white)
                .appFont(size: 14, style: .regular)
                .padding(.top, 30)
            
            Spacer()
            
        }
        .padding(.horizontal, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .navigationBarHidden(true)
    }
}

#Preview {
    NotificaionsScreen()
}
