//
//  PostsList.swift
//  socialcademy
//
//  Created by morealcode on 03/08/2026.
//

import SwiftUI

struct PostsList: View {

    @State var viewModel = PostsViewModel()
    private let fetchOnAppear: Bool

    @State private var searchText: String = ""
    @State private var showNewPostForm: Bool = false

    init(
        viewModel: PostsViewModel = PostsViewModel(),
        fetchOnAppear: Bool = true
    ) {
        _viewModel = State(
            initialValue: viewModel
        )

        self.fetchOnAppear = fetchOnAppear
    }

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.posts {

                case .loading:
                    ProgressView()

                case .error(let error):
                    EmptyListView(
                        title: "Cannot Load Posts",
                        message: error.localizedDescription,
                        retryAction: {
                            viewModel.fetchPosts()
                        }
                    )

                case .empty:
                    EmptyListView(
                        title: "No Posts",
                        message: "There aren’t any posts yet."
                    )

                case .loaded(let posts):
                    List(posts) { post in
                        if searchText.isEmpty || post.contains(searchText) {
                            PostRow(
                                post: post,
                                deleteAction: viewModel.makeDeleteAction(
                                    for: post
                                ),
                                favoriteAction: viewModel.makeFavoriteAction(
                                    for: post
                                )
                            )
                        }
                    }
                    .animation(.default, value: posts)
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
            NewPostForm(createAction: viewModel.makeCreateAction())
        }
        .onAppear {
            if fetchOnAppear {
                viewModel.fetchPosts()
            }
        }
    }
}

#if DEBUG
    struct PostsList_Previews: PreviewProvider {
        static var previews: some View {
            ListPreview(state: .loaded([Post.testPost]))
            ListPreview(state: .empty)
            ListPreview(state: .error)
            ListPreview(state: .loading)
        }

        @MainActor
        private struct ListPreview: View {
            let state: Loadable<[Post]>

            var body: some View {
                let postsRepository = PostsRepositoryStub(state: state)
                let viewModel = PostsViewModel(postsRepository: postsRepository)
                PostsList(viewModel: viewModel)
            }
        }
    }
#endif
