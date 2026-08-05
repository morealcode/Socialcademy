//
//  PostsRepository.swift
//  socialcademy
//
//  Created by morealcode on 04/08/2026.
//

import FirebaseFirestore
import Foundation

protocol PostsRepositoryProtocol {
    func fetchAllPosts() async throws -> [Post]
    func fetchFavoritePosts() async throws -> [Post]
    func create(_ post: Post) async throws
    func delete(_ post: Post) async throws
    func favorite(_ post: Post) async throws
    func unfavorite(_ post: Post) async throws
}

#if DEBUG
    struct PostsRepositoryStub: PostsRepositoryProtocol {
        let state: Loadable<[Post]>

        func fetchAllPosts() async throws -> [Post] {
            return try await state.simulate()
        }

        func fetchFavoritePosts() async throws -> [Post] {
            return try await state.simulate()
        }

        func create(_ post: Post) async throws {}
        func delete(_ post: Post) async throws {}
        func favorite(_ post: Post) async throws {}
        func unfavorite(_ post: Post) async throws {}
    }
#endif

struct PostsRepository: PostsRepositoryProtocol {
    let postsReference = Firestore.firestore().collection("posts")

    func create(_ post: Post) async throws {
        let document = postsReference.document(post.id.uuidString)
        try await document.setData(from: post)
    }

    func fetchAllPosts() async throws -> [Post] {
        return try await fetchPosts(from: postsReference)
    }

    func fetchFavoritePosts() async throws -> [Post] {
        return try await fetchPosts(
            from: postsReference.whereField("isFavorite", isEqualTo: true)
        )
    }

    private func fetchPosts(from query: Query) async throws -> [Post] {
        let snapshot =
            try await query
            .order(by: "timestamp", descending: true)
            .getDocuments()
        return snapshot.documents.compactMap { document in
            try! document.data(as: Post.self)
        }
    }

    func delete(_ post: Post) async throws {
        let document = postsReference.document(post.id.uuidString)
        try await document.delete()
    }

    func favorite(_ post: Post) async throws {
        let document = postsReference.document(post.id.uuidString)
        try await document.setData(["isFavorite": true], merge: true)
    }

    func unfavorite(_ post: Post) async throws {
        let document = postsReference.document(post.id.uuidString)
        try await document.setData(["isFavorite": false], merge: true)
    }
}

extension DocumentReference {
    fileprivate func setData<T: Encodable>(from value: T) async throws {
        try await withCheckedThrowingContinuation {
            (continuation: CheckedContinuation<Void, Error>) in

            do {
                try self.setData(from: value) { error in
                    if let error {
                        continuation.resume(throwing: error)
                    } else {
                        continuation.resume(returning: ())
                    }
                }
            } catch {
                continuation.resume(throwing: error)
            }
        }
    }
}
