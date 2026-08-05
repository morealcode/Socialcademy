//
//  PostRow.swift
//  socialcademy
//
//  Created by morealcode on 03/08/2026.
//

import SwiftUI

struct PostRow: View {
    @Bindable var viewModel: PostRowViewModel

    @State private var showDeleteAlert = false

    var body: some View {        
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(viewModel.authorName)
                    .font(.subheadline)
                    .fontWeight(.medium)
                Spacer()
                Text(
                    viewModel.timestamp.formatted(
                        date: .abbreviated,
                        time: .omitted
                    )
                )
                .font(.caption)
            }
            .foregroundStyle(.gray)
            Text(viewModel.title)
                .font(.title3)
                .fontWeight(.semibold)
            Text(viewModel.content)
            HStack {
                FavoriteButton(
                    isFavorite: viewModel.isFavorite,
                    action: viewModel.favoritePost
                )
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
            Button("Delete", role: .destructive, action: viewModel.deletePost)
        } message: {
            Text("Are you sure you want to delete this post?")
        }
        .alert("Cannot Delete Post", error: $viewModel.error)
    }
}

struct FavoriteButton: View {
    let isFavorite: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            if isFavorite {
                Label("Remove from Favorites", systemImage: "heart.fill")
            } else {
                Label("Add to Favorites", systemImage: "heart")
            }
        }
        .foregroundStyle(isFavorite ? .red : .gray)
        .animation(.default, value: isFavorite)
    }
}

#Preview("PostRow") {
    List {
        PostRow(
            viewModel: PostRowViewModel(
                post: Post.testPost,
                deleteAction: {},
                favoriteAction: {}
            )
        )
    }
}

#Preview("FavoriteButton") {
    @Previewable @State var isFavorite: Bool = true

    FavoriteButton(
        isFavorite: isFavorite,
        action: {
            isFavorite.toggle()
        }
    )
}
