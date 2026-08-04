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
    var posts = [Post.testPost]

    func makeCreateAction() -> NewPostForm.CreateAction {
        return { [weak self] post in
            try await PostsRepository.create(post)
            self?.posts.insert(post, at: 0)
        }
    }
}
