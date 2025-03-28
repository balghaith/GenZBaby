//
//  BlogFeedView.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import SwiftUI

struct BlogFeedView: View {
    let posts = BlogPost.samplePosts

    var body: some View {
        NavigationView {
            List(posts) { post in
                NavigationLink(destination: BlogPostView(post: post)) {
                    PostRowView(post: post)
                }
            }
            .navigationTitle("GenZ Baby Blog")
            .toolbar {
                NavigationLink("New Post", destination: CreatePostView())
            }
        }
    }
}
#Preview {
    BlogFeedView()
}
