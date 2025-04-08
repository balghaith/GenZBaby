//
//  BlogFeedView.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import SwiftUI
import FirebaseAuth

struct BlogFeedView: View {
    @EnvironmentObject var firestoreManager: FirestoreManager
    @AppStorage("isloggedin") var loggedin: Bool = false
    @State private var selectedFilters: [String] = []

    var filteredPosts: [BlogPost] {
        if selectedFilters.isEmpty {
            return firestoreManager.posts
        } else {
            return firestoreManager.posts.filter { selectedFilters.contains($0.category) }
        }
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 8) {

                FilterView(selectedFilters: $selectedFilters)
                
                if filteredPosts.isEmpty {
                    Spacer()
                    Text("No posts found for selected filter(s).")
                        .foregroundColor(.gray)
                        .padding()
                    Spacer()
                } else {
                    List(filteredPosts) { post in
                        NavigationLink(destination: BlogPostView(post: post)) {
                            PostRowView(post: post)
                        }
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationTitle("Blog Feed")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        do {
                            try Auth.auth().signOut()
                            loggedin = false
                        } catch {
                            print("Error signing out: \(error.localizedDescription)")
                        }
                    }) {
                        Image(systemName: "power")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: CreatePostView()) {
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                firestoreManager.fetchPosts()
            }
        }
    }
}

#Preview {
    BlogFeedView()
        .environmentObject(FirestoreManager())
}
