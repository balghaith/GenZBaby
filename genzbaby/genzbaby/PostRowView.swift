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
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color("BlueAccent").opacity(0.3))
                .shadow(radius: 2)

            VStack(alignment: .leading, spacing: 6) {
                Text(post.title)
                    .font(.headline)
                    .foregroundColor(.black)

                Text(post.category)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding()
        }
        .padding(.vertical, 4)
    }
}
#Preview {
    PostRowView(post: BlogPost.samplePosts[0])
}
