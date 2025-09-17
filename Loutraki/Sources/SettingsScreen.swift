
import SwiftUI
import WebKit
import StoreKit

struct SettingsScreen: View {
    @State private var isPresentTerms = false
    @State private var isPresentPolicy = false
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
                
                Text("Settings")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
                    .padding(.trailing, 24)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            VStack(spacing: 15) {
                ActionRow(title: "Rate App") {
                    requestAppReview()
                }
                
                ActionRow(title: "Terms of Service") {
                    isPresentTerms = true
                }
                .sheet(isPresented: $isPresentTerms) {
                    NavigationStack {
                        WebView(url: URL(string: "https://sites.google.com/view/loutraki-club-hotel/terms-of-service")!)
                            .ignoresSafeArea()
                            .navigationTitle("Terms of Service")
                            .navigationBarTitleDisplayMode(.inline)
                    }
                }
                
                ActionRow(title: "Privacy Policy") {
                    isPresentPolicy = true
                }
                .sheet(isPresented: $isPresentPolicy) {
                    NavigationStack {
                        WebView(url: URL(string: "https://sites.google.com/view/loutraki-club-hotel/privacy-policy")!)
                            .ignoresSafeArea()
                            .navigationTitle("Privacy Policy")
                            .navigationBarTitleDisplayMode(.inline)
                    }
                }
            }
            .padding(.top, 30)
            
            Spacer()
            
        }
        .padding(.horizontal, 40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .navigationBarHidden(true)
    }
    
    func requestAppReview() {
       if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
           SKStoreReviewController.requestReview(in: scene)
       }
   }
}

#Preview {
    SettingsScreen()
}

struct ActionRow: View {
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundStyle(.white)
                    .appFont(size: 16, style: .bold)
                    .padding(.trailing, 24)
                
                Image(.rightArrow)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
            }
            .padding(14)
            .background(Color(r: 24, g: 24, b: 24))
            .cornerRadius(100)
        }
        .buttonStyle(.plain)
    }
}

struct WebView: UIViewRepresentable {
    let url: URL
    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        webView.load(request)
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    var items: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
