
import Foundation
import FirebaseCore
import FirebaseFirestore
import FirebaseAuth
import SwiftUI

protocol AuthMainProtocol {
    var isFormValid: Bool { get }
}

@MainActor
class AuthMain: ObservableObject {
    @Published var text: String = ""
    @Published var name: String = ""
    @Published var email: String = ""
    
    @Published var userSession: FirebaseAuth.User?
    @Published var currentuser: User?
    @Published var isRegistration: Bool = false
    
    init() {
        self.userSession = Auth.auth().currentUser
        
        Auth.auth().addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                self?.userSession = user
                if user == nil {
                    self?.currentuser = nil
                    self?.isRegistration = false
                }
            }
        }
        
        Task {
            await fetchUser()
        }
    }
    
    func signInAnonymously() async {
        do {
            let result = try await Auth.auth().signInAnonymously()
            self.userSession = result.user
            self.isRegistration = true
        } catch {
            text = "Error signing in anonymously: \(error.localizedDescription)"
        }
    }
    
    
    func signIn(email: String, password: String) async throws {
        do {
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            self.userSession = result.user
            await fetchUser()
        } catch {
            text = "Error login: \(error.localizedDescription)"
        }
    }
    
    func createUser(withEmail email: String, password: String, name: String) async throws {
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            self.userSession = result.user
            self.isRegistration = true
            
            let user = User(id: result.user.uid, name: name, email: email)
            let encodedUser = try Firestore.Encoder().encode(user)
            try await Firestore.firestore().collection("users").document(user.id).setData(encodedUser)
            
            await fetchUser()
        } catch {
            text = "Error create user: \(error.localizedDescription)"
            print(error.localizedDescription)
        }
    }
    
    func deleteUserAccount(completion: @escaping (Result<Void, Error>) -> Void) {
        guard let user = Auth.auth().currentUser else {
            completion(.failure(NSError(domain: "UserErrorDomain", code: 0, userInfo: [NSLocalizedDescriptionKey: "No user is currently signed in."])) )
            return
        }
        
        user.delete { [weak self] error in
            if let error = error {
                completion(.failure(error))
            } else {
                DispatchQueue.main.async {
                    self?.userSession = nil
                    self?.currentuser = nil
                    self?.isRegistration = false
                }
                FavoritesManager.shared.clearAllForCurrentUser()
                completion(.success(()))
            }
        }
    }
    
    
    func signOut() {
        do {
            try Auth.auth().signOut()
            DispatchQueue.main.async {
                self.userSession = nil
                self.currentuser = nil
                self.isRegistration = false
            }
        } catch {
            text = "Error signout: \(error.localizedDescription)"
        }
    }
    
    func fetchUser() async {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        
        do {
            let snapshot = try await Firestore.firestore().collection("users").document(uid).getDocument()
            self.currentuser = try snapshot.data(as: User.self)
        } catch {
            print("\(error.localizedDescription)")
        }
    }
}

struct User: Codable, Identifiable {
    let id: String
    let name: String
    let email: String
}
