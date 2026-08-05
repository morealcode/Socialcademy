//
//  AuthService.swift
//  socialcademy
//
//  Created by morealcode on 05/08/2026.
//

import FirebaseAuth
import Foundation
import Observation

@MainActor
@Observable
class AuthService {
    var isAuthenticated: Bool = false

    private let auth = Auth.auth()
    private var listener: AuthStateDidChangeListenerHandle?

    init() {
        listener = auth.addStateDidChangeListener { [weak self] _, user in
            self?.isAuthenticated = user != nil
        }
    }

    func createAccount(name: String, email: String, password: String)
        async throws
    {
        let result = try await auth.createUser(
            withEmail: email,
            password: password
        )
        try await result.user.updateProfile(\.displayName, to: name)
    }

    func signIn(email: String, password: String) async throws {
        try await auth.signIn(withEmail: email, password: password)
    }

    func signOut() throws {
        try auth.signOut()
    }

}

extension FirebaseAuth.User {
    fileprivate func updateProfile<T>(
        _ keyPath: WritableKeyPath<UserProfileChangeRequest, T>,
        to newValue: T
    ) async throws {
        var profileChangeRequest = createProfileChangeRequest()
        profileChangeRequest[keyPath: keyPath] = newValue
        try await profileChangeRequest.commitChanges()
    }
}
