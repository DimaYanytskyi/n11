
import UIKit
import FirebaseCore
import SwiftUI

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        FirebaseApp.configure()
        
        window = UIWindow(frame: UIScreen.main.bounds)
        
        let rootView = RootViewController()
        let hostingController = UIHostingController(rootView: rootView)
        
        window?.rootViewController = hostingController
        window?.makeKeyAndVisible()
        
        return true
    }
}

