//
//  PostsViewModel.swift
//  socialcademy
//
//  Created by morealcode on 04/08/2026.
//

import Foundation
import Observation

@Observable
class PostsViewModel {

    enum Filter {
        case all, favorites
    }

    var posts: Loadable<[Post]> = .loading

    private let filter: Filter
    private let postsRepository: PostsRepositoryProtocol

    init(
        filter: Filter = .all,
        postsRepository: PostsRepositoryProtocol = PostsRepository()
    ) {
        self.filter = filter
        self.postsRepository = postsRepository
    }

    var title: String {
        switch filter {
        case .all:
            return "Posts"
        case .favorites:
            return "Favorites"
        }
    }

    func fetchPosts() {
        Task {
            do {
                posts = .loaded(
                    try await postsRepository.fetchPosts(matching: filter)
                )
            } catch {
                print("[PostsViewModel] Cannot fetch posts: \(error)")
                posts = .error(error)
            }
        }
    }

    func makeCreateAction() -> NewPostForm.CreateAction {
        return { [weak self] post in
            try await self?.postsRepository.create(post)
            self?.posts.value?.insert(post, at: 0)
        }
    }

    func makePostRowViewModel(for post: Post) -> PostRowViewModel {
        return PostRowViewModel(
            post: post,
            deleteAction: { [weak self] in
                try await self?.postsRepository.delete(post)
                self?.posts.value?.removeAll { $0 == post }
            },
            favoriteAction: { [weak self] in
                let newValue = !post.isFavorite
                try await newValue
                    ? self?.postsRepository.favorite(post)
                    : self?.postsRepository.unfavorite(post)
                guard let i = self?.posts.value?.firstIndex(of: post) else {
                    return
                }
                self?.posts.value?[i].isFavorite = newValue
            }
        )
    }
}

extension PostsRepositoryProtocol {
    fileprivate func fetchPosts(matching filter: PostsViewModel.Filter)
        async throws -> [Post]
    {
        switch filter {
        case .all:
            return try await fetchAllPosts()
        case .favorites:
            return try await fetchFavoritePosts()
        }
    }
}
