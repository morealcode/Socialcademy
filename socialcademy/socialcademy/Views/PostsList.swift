//
//  PostsList.swift
//  socialcademy
//
//  Created by morealcode on 03/08/2026.
//

import SwiftUI

struct PostsList: View {

    private var posts = [Post.testPost]

    @State private var searchText: String = ""
    @State private var showNewPostForm: Bool = false

    var body: some View {
        NavigationStack {
            List(posts) { post in
                if searchText.isEmpty || post.contains(searchText) {
                    PostRow(post: post)
                }
            }
            .searchable(text: $searchText)
            .navigationTitle("Posts")
            .toolbar {
                Button {
                    showNewPostForm = true
                } label: {
                    Label("New post", systemImage: "square.and.pencil")
                }
            }
        }
        .sheet(isPresented: $showNewPostForm) {
            NewPostForm(createAction: { _ in })
        }
    }
}

#Preview {
    PostsList()
}
