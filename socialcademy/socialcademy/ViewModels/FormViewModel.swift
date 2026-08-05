//
//  FormViewModel.swift
//  socialcademy
//
//  Created by morealcode on 05/08/2026.
//

import Foundation

@MainActor
@Observable
@dynamicMemberLookup
class FormViewModel<Value> {
    typealias Action = (Value) async throws -> Void

    var value: Value
    var error: Error?
    var isWorking: Bool = false

    subscript<T>(dynamicMember keyPath: WritableKeyPath<Value, T>) -> T {
        get { value[keyPath: keyPath] }
        set { value[keyPath: keyPath] = newValue }
    }

    private let action: Action

    init(initialValue: Value, action: @escaping Action) {
        self.value = initialValue
        self.action = action
    }

    private func handleSubmit() async {
        isWorking = true
        do {
            try await action(value)
        } catch {
            print("[FormViewModel] Cannot submit: \(error)")
            self.error = error
        }
        isWorking = false
    }

    nonisolated func submit() {
        Task {
            await handleSubmit()
        }
    }
}
