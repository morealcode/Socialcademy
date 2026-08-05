//
//  PostRow.swift
//  socialcademy
//
//  Created by morealcode on 03/08/2026.
//

import SwiftUI

struct PostRow: View {
    typealias DeleteAction = () async throws -> Void

    @State private var showDeleteAlert = false
    @State private var error: Error?

    let post: Post
    let deleteAction: DeleteAction

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(post.authorName)
                    .font(.subheadline)
                    .fontWeight(.medium)
                Spacer()
                Text(
                    post.timestamp.formatted(date: .abbreviated, time: .omitted)
                )
                .font(.caption)
            }
            .foregroundStyle(.gray)
            Text(post.title)
                .font(.title3)
                .fontWeight(.semibold)
            Text(post.content)
            HStack {
                Spacer()
                Button(
                    role: .destructive,
                    action: {
                        showDeleteAlert = true
                    }
                ) {
                    Label("Delete", systemImage: "trash")
                }
                .labelStyle(.iconOnly)
                .buttonStyle(.borderless)
            }
        }
        .padding(.vertical)
        .alert(
            "Delete this post?",
            isPresented: $showDeleteAlert
        ) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive, action: deletePost)
        } message: {
            Text("Are you sure you want to delete this post?")
        }
        .alert("Cannot Delete Post", error: $error)
    }

    private func deletePost() {
        Task {
            do {
                try await deleteAction()
            } catch {
                print("[PostRow] Cannot delete post: \(error)")
                self.error = error
            }
        }
    }
}

#Preview {
    PostRow(post: Post.testPost, deleteAction: {})
}
