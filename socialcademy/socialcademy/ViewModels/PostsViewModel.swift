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
    private let postsRepository: PostsRepositoryProtocol
    var posts: Loadable<[Post]> = .loading

    init(postsRepository: PostsRepositoryProtocol = PostsRepository()) {
        self.postsRepository = postsRepository
    }

    func fetchPosts() {
        Task {
            do {
                posts = .loaded(
                    try await postsRepository.fetchPosts()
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

    func makeDeleteAction(for post: Post) -> PostRow.DeleteAction {
        return { [weak self] in
            try await self?.postsRepository.delete(post)
            self?.posts.value?.removeAll { $0.id == post.id }
        }
    }
}
