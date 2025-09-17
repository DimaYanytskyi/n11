
import Foundation
import FirebaseAuth

final class RatingManager: ObservableObject {
    static let shared = RatingManager()
    
    private let userDefaults = UserDefaults.standard
    private let storagePrefix = "ratings."
    
    private init() {}
    
    func getRating(for item: any PlaceItem) -> Int {
        guard let uid = currentUserId() else { return 0 }
        let key = makeKey(for: item)
        return userDefaults.integer(forKey: storageKey(for: uid, key: key))
    }
    
    func setRating(_ rating: Int, for item: any PlaceItem) {
        guard let uid = currentUserId() else { return }
        let key = makeKey(for: item)
        let clampedRating = max(0, min(5, rating))
        userDefaults.set(clampedRating, forKey: storageKey(for: uid, key: key))
    }
    
    func clearRating(for item: any PlaceItem) {
        guard let uid = currentUserId() else { return }
        let key = makeKey(for: item)
        userDefaults.removeObject(forKey: storageKey(for: uid, key: key))
    }
    
    func clearAllRatingsForCurrentUser() {
        guard let uid = currentUserId() else { return }
        let keys = userDefaults.dictionaryRepresentation().keys
        let ratingKeys = keys.filter { $0.hasPrefix(storageKey(for: uid, key: "")) }
        for key in ratingKeys {
            userDefaults.removeObject(forKey: key)
        }
    }
    
    func currentUserId() -> String? {
        Auth.auth().currentUser?.uid
    }
    
    private func makeKey(for item: any PlaceItem) -> String {
        let typeName = String(describing: type(of: item))
        return "\(typeName)|\(item.name)|\(item.address)"
    }
    
    private func storageKey(for uid: String, key: String) -> String {
        storagePrefix + uid + "." + key
    }
}

