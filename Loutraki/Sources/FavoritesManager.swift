
import Foundation
import FirebaseAuth

final class FavoritesManager: ObservableObject {
    static let shared = FavoritesManager()
    
    private let userDefaults = UserDefaults.standard
    private let storagePrefix = "favorites."
    
    private init() {}
    
    func isFavorite(_ item: any PlaceItem) -> Bool {
        guard let uid = currentUserId() else { return false }
        let keys = favoriteKeys(for: uid)
        return keys.contains(makeKey(for: item))
    }
    
    func toggleFavorite(_ item: any PlaceItem) {
        guard let uid = currentUserId() else { return }
        var keys = favoriteKeys(for: uid)
        let key = makeKey(for: item)
        if let idx = keys.firstIndex(of: key) {
            keys.remove(at: idx)
        } else {
            keys.append(key)
        }
        save(keys: keys, for: uid)
    }
    
    func favoriteKeysForCurrentUser() -> [String] {
        guard let uid = currentUserId() else { return [] }
        return favoriteKeys(for: uid)
    }
    
    func clearAllForCurrentUser() {
        guard let uid = currentUserId() else { return }
        userDefaults.removeObject(forKey: storageKey(for: uid))
    }
    
    func currentUserId() -> String? {
        Auth.auth().currentUser?.uid
    }
    
    private func makeKey(for item: any PlaceItem) -> String {
        let typeName = String(describing: type(of: item))
        return "\(typeName)|\(item.name)|\(item.address)"
    }
    
    private func storageKey(for uid: String) -> String {
        storagePrefix + uid
    }
    
    private func favoriteKeys(for uid: String) -> [String] {
        userDefaults.array(forKey: storageKey(for: uid)) as? [String] ?? []
    }
    
    private func save(keys: [String], for uid: String) {
        userDefaults.set(keys, forKey: storageKey(for: uid))
    }
}


