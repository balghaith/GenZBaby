//
//  genzbabyApp.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()
    return true
  }
}

@main
struct genzbaby: App {
    @StateObject var firestoreManager = FirestoreManager()

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            Login()
                .environmentObject(firestoreManager)
        }
    }
}
