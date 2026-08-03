//
//  PostRow.swift
//  socialcademy
//
//  Created by morealcode on 03/08/2026.
//

import SwiftUI

struct PostRow: View {
    let post: Post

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
        }
        .padding(.vertical)
    }
}

#Preview {
    PostRow(post: Post.testPost)
}
