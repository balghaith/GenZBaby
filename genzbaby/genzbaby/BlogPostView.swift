//
//  BlogPostView.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import SwiftUI
import FirebaseAuth

struct BlogPostView: View {
    let post: BlogPost

    @EnvironmentObject var firestoreManager: FirestoreManager
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(post.title)
                    .font(.title)
                    .fontWeight(.bold)

                if let imageURL = post.imageURL,
                   let url = URL(string: imageURL),
                   !imageURL.isEmpty {
                    AsyncImage(url: url) { image in
                        image.resizable()
                             .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(height: 250)
                    .clipped()
                    .cornerRadius(10)
                }

                Text("Category: \(post.category)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text(post.content)
                    .font(.body)
                    .lineSpacing(5)

                Spacer()

                if true {
                    Button(role: .destructive) {
                        firestoreManager.deletePost(post)
                        dismiss()
                    } label: {
                        Label("Delete Post", systemImage: "trash")
                            .frame(maxWidth: .infinity)
                    }
                    .padding(.top)
                }
            }
            .padding()
        }
        .navigationTitle("Post")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    BlogPostView(post: BlogPost.samplePosts[0])
}
