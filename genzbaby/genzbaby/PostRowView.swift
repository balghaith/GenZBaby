//
//  PostRowView.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import SwiftUI

struct PostRowView: View {
    let post: BlogPost

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(post.title)
                .font(.headline)
            Text(post.category)
                .font(.subheadline)
                .foregroundColor(.gray)
            Text(post.content.prefix(80) + "...")
                .font(.body)
                .lineLimit(2)
        }
        .padding(.vertical, 6)
    }
}
#Preview {
    PostRowView(post: BlogPost.samplePosts[0])
}
