//
//  BlogFeedView.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import SwiftUI

struct BlogFeedView: View {
    @State private var FilterChoice: String? = nil
    let categories = ["Movies", "TV Shows", "Songs"]
    let posts = BlogPost.samplePosts
    
    var FilteredPosts: [BlogPost] {
        if let category = FilterChoice {
            return posts.filter { $0.category == category }
        } else {
            return posts
        }
    }
    var body: some View {
        NavigationView {
            VStack {
                FilterView(FilterChoice: $FilterChoice, categories: categories)
                
                List(FilteredPosts) { post in
                    NavigationLink(destination: BlogPostView (post: post)) {
                        PostRowView(post: post)
                    }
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
