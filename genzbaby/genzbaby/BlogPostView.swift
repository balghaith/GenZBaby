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
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color("MintBackground").ignoresSafeArea()

            VStack(alignment: .leading, spacing: 16) {
                Text(post.title)
                    .font(.title)
                    .fontWeight(.bold)

                Text("Category: \(post.category)")
                    .font(.subheadline)
                    .foregroundColor(.gray)

                Text(post.content)
                    .font(.body)

                Spacer()

                Button(action: {
                    firestoreManager.deletePost(post)
                    dismiss()
                }) {
                    Label("Delete Post", systemImage: "trash")
                        .padding()
                        .foregroundColor(.white)
                        .background(Color.red)
                        .clipShape(Capsule())
                }
                .padding(.top, 20)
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
