
import Foundation
import SwiftUI

struct SupportScreen: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var message: String = ""
    @State private var email: String = ""
    @State private var isAlert: Bool = false
    @State private var selectedImage: UIImage?
    @State private var showImagePicker = false
    @State private var showImagePickerSheet: Bool = false
    @State private var showingNotifications = false
    @State private var imageSource: UIImagePickerController.SourceType = .photoLibrary
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button {
                    presentationMode.wrappedValue.dismiss()
                } label: {
                    Image(.leftArrow)
                        .resizable()
                        .scaledToFit()
                }
                .frame(width: 24, height: 24)
                
                Text("Support")
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .appFont(size: 18, style: .bold)
                    .padding(.trailing, 24)
            }
            .padding(16)
            .background(.white.opacity(0.1))
            .cornerRadius(100)
            .padding(.top, 40)
            
            ScrollView(showsIndicators: false) {
                Text("Thank you for your request! We will review it shortly and give you an answer")
                    .foregroundStyle(.white)
                    .appFont(size: 14, style: .regular)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 30)
                
                Group {
                    if let selectedImage = selectedImage {
                        Image(uiImage: selectedImage)
                            .resizable()
                            .frame(height: 60)
                            .cornerRadius(20)
                    } else {
                        Image(.addPhotosImg)
                            .resizable()
                            .scaledToFit()
                    }
                }
                .padding(.bottom, 24)
                .onTapGesture {
                    showImagePickerSheet = true
                }
                
                TextField("", text: $email, prompt:
                            Text("Email")
                    .foregroundColor(.white)
                    .font(.custom("Gilroy-SemiBold", size: 16))
                )
                .foregroundColor(.white)
                .appFont(size: 16, style: .semiBold)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .padding(20)
                .background(Color.init(r: 12, g: 12, b: 12))
                .cornerRadius(100)
                
                ZStack(alignment: .topLeading) {
                    TextEditor(text: $message)
                        .appFont(size: 16, style: .semiBold)
                        .foregroundColor(.white)
                        .scrollContentBackground(.hidden)
                        .padding(12)
                    
                    if message.isEmpty {
                        Text("Message")
                            .appFont(size: 16, style: .semiBold)
                            .padding(20)
                            .foregroundColor(.white)
                    }
                }
                .frame(minHeight: 322)
                .background(Color.init(r: 12, g: 12, b: 12))
                .cornerRadius(24)
                .padding(.top, 20)
                .padding(.bottom, 30)
                
                Button {
                    isAlert = true
                } label: {
                    Text("Send Message")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .appFont(size: 18, style: .bold)
                }
                .padding(23)
                .background(Color.init(r: 170, g: 142, b: 68))
                .cornerRadius(60)
                .alert("", isPresented: $isAlert) {
                    Button("OK", role: .cancel) {
                        
                    }
                } message: {
                    Text(email.contains(where: { $0 == "@" }) ? "Thank you for your request! We will review it shortly and give you an answer" : "Please enter a valid email address")
                }
                
            }
            .padding(.bottom, 3)
        }
        .padding(.horizontal, 40)
        .padding(.bottom, 74)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.init(r: 21, g: 21, b: 21))
        .navigationBarBackButtonHidden(true)
        .sheet(isPresented: $showImagePickerSheet) {
            ImagePickerBottomSheet(showImagePickerSheet: $showImagePickerSheet, showImagePicker: $showImagePicker, imageSource: $imageSource)
                .presentationDetents([.height(180)])
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(selectedImage: $selectedImage, sourceType: imageSource)
        }
    }
}

#Preview {
    SupportScreen()
}

struct ImagePicker: UIViewControllerRepresentable {
    @Binding var selectedImage: UIImage?
    let sourceType: UIImagePickerController.SourceType
    @Environment(\.dismiss) private var dismiss
    
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = sourceType
        picker.allowsEditing = true
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePicker
        
        init(_ parent: ImagePicker) {
            self.parent = parent
        }
        
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let editedImage = info[.editedImage] as? UIImage {
                parent.selectedImage = editedImage
            } else if let originalImage = info[.originalImage] as? UIImage {
                parent.selectedImage = originalImage
            }
            parent.dismiss()
        }
        
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
}

struct ImagePickerBottomSheet: View {
    @Binding var showImagePickerSheet: Bool
    @Binding var showImagePicker: Bool
    @Binding var imageSource: UIImagePickerController.SourceType
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            Image(.folderAdd)
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
                .padding(.bottom, 10)
            
            Text("Select the type of file you want to attach")
                .appFont(size: 14, style: .regular)
                .foregroundColor(Color.init(r: 23, g: 23, b: 23))
                .multilineTextAlignment(.center)
                .padding(.bottom, 30)
            
            HStack(spacing: 20) {
                Button {
                    imageSource = .camera
                    showImagePickerSheet = false
                    showImagePicker = true
                } label: {
                    Text("Camera")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .appFont(size: 18, style: .bold)
                }
                .padding(23)
                .background(Color.init(r: 48, g: 76, b: 128))
                .cornerRadius(100)
                
                Button {
                    imageSource = .photoLibrary
                    showImagePickerSheet = false
                    showImagePicker = true
                } label: {
                    Text("Gallery")
                        .frame(maxWidth: .infinity)
                        .foregroundStyle(.white)
                        .appFont(size: 18, style: .bold)
                }
                .padding(23)
                .background(Color.init(r: 170, g: 142, b: 68))
                .cornerRadius(100)
            }
            .padding(.horizontal, 28)
            .padding(.bottom, 9)
        }
        .frame(maxWidth: .infinity)
        .background(.white)
    }
}
