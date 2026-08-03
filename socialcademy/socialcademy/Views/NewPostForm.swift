//
//  NewPostForm.swift
//  socialcademy
//
//  Created by morealcode on 03/08/2026.
//

import SwiftUI

struct NewPostForm: View {
    @Environment(\.dismiss) private var dismiss
    
    typealias CreateAction = (Post) -> Void
    let createAction: CreateAction

    @State private var post = Post(title: "", content: "", authorName: "")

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
                    Text("Create Post")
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
    }

    private func createPost() {
        //        print("[NewPostForm] Creating new post...")
        createAction(post)
        dismiss()
    }
}

#Preview {
    NewPostForm(createAction: { _ in })
}
