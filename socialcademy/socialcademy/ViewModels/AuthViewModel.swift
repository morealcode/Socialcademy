//
//  AuthViewModel.swift
//  socialcademy
//
//  Created by morealcode on 05/08/2026.
//

import Foundation
import Observation

@MainActor
@Observable
class AuthViewModel {
    var email = ""
    var password = ""

    private let authService = AuthService()

    var isAuthenticated: Bool {
        authService.isAuthenticated
    }

    func signIn() {
        Task {
            do {
                try await authService.signIn(email: email, password: password)
            } catch {
                print("[AuthViewModel] Cannot sign in: \(error)")
            }
        }
    }

    func makeSignInViewModel() -> SignInViewModel {
        return SignInViewModel(action: authService.signIn(email:password:))
    }

    func makeCreateAccountViewModel() -> CreateAccountViewModel {
        return CreateAccountViewModel(
            action: authService.createAccount(name:email:password:)
        )
    }
}

extension AuthViewModel {
    class SignInViewModel: FormViewModel<(email: String, password: String)> {
        convenience init(action: @escaping Action) {
            self.init(initialValue: (email: "", password: ""), action: action)
        }
    }

    class CreateAccountViewModel: FormViewModel<
        (name: String, email: String, password: String)
    >
    {
        convenience init(action: @escaping Action) {
            self.init(
                initialValue: (name: "", email: "", password: ""),
                action: action
            )
        }
    }
}
