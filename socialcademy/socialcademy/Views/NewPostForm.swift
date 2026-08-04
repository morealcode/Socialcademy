//
//  NewPostForm.swift
//  socialcademy
//
//  Created by morealcode on 03/08/2026.
//

import SwiftUI

enum FormState {
    case idle, working, error

    var isError: Bool {
        get {
            self == .error
        }
        set {
            guard !newValue else { return }
            self = .idle
        }
    }
}

struct NewPostForm: View {
    @Environment(\.dismiss) private var dismiss

    typealias CreateAction = (Post) async throws -> Void
    let createAction: CreateAction

    @State private var post = Post(title: "", content: "", authorName: "")
    @State private var state = FormState.idle

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Title", text: $post.title)
                    TextField("Author Name", text: $post.authorName)
                }
                Section("Content") {
                    TextEditor(text: $post.content)
                        .multilineTextAlignment(.leading)
                }
                Button(action: createPost) {
                    if state == .working {
                        ProgressView()
                    } else {
                        Text("Create Post")
                    }
                }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white)
                .padding()
                .listRowBackground(Color.accentColor)
            }
            .onSubmit(createPost)
            .navigationTitle("New post")
        }
        .disabled(state == .working)
        .alert("Cannot Create Post", isPresented: $state.isError) {
            Text("Sorry, something went wrong.")
        }
    }

    private func createPost() {
        Task {
            state = .working
            do {
                try await createAction(post)
                dismiss()
            } catch {
                print("[NewPostForm] Cannot create post: \(error)")
                state = .error
            }
        }
    }
}

#Preview {
    NewPostForm { post in
        try await Task.sleep(for: .milliseconds(500))
        print("Preview — création du post : \(post.title)")
    }
}
