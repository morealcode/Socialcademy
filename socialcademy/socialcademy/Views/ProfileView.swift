//
//  ProfileView.swift
//  socialcademy
//
//  Created by morealcode on 05/08/2026.
//

import FirebaseAuth
import SwiftUI

struct ProfileView: View {
    var body: some View {
        Button(
            "Sign Out",
            action: {
                try! Auth.auth().signOut()
            }
        )
    }
}

#Preview {
    ProfileView()
}
