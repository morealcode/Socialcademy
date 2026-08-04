//
//  PostsRepository.swift
//  socialcademy
//
//  Created by morealcode on 04/08/2026.
//

import FirebaseFirestore
import Foundation

struct PostsRepository {
    static let postsReference = Firestore.firestore().collection("posts")

    static func create(_ post: Post) async throws {
        let document = postsReference.document(post.id.uuidString)
        try await document.setData(from: post)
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
