//
//  socialcademyApp.swift
//  socialcademy
//
//  Created by morealcode on 03/08/2026.
//

import Firebase
import SwiftUI

@main
struct socialcademyApp: App {

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
    }
}
