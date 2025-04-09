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
        NavigationStack {
            ZStack {
                Color("MintBackground").ignoresSafeArea()

                VStack(spacing: 12) {
                    HStack {
                        Button(action: {
                            do {
                                try Auth.auth().signOut()
                                loggedin = false
                            } catch {
                                print("Error signing out: \(error.localizedDescription)")
                            }
                        }) {
                            Image(systemName: "power")
                                .foregroundColor(.black)
                                .padding()
                        }

                        Spacer()

                        NavigationLink(destination: CreatePostView()) {
                            Image(systemName: "plus")
                                .foregroundColor(.black)
                                .padding()
                        }
                    }

                    Text("GenZCrib")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                    Text("Your UID: \(Auth.auth().currentUser?.uid ?? "Not logged in")")
                        .font(.caption)
                        .foregroundColor(.gray)
                        .padding(.top, 10)

                    FilterView(selectedFilters: $selectedFilters)

                    ScrollView {
                        VStack(spacing: 16) {
                            if filteredPosts.isEmpty {
                                VStack {
                                    Spacer()
                                    Text("Whoops. Nothing here yet. Totally lame!")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                        .multilineTextAlignment(.center)
                                        .padding()
                                    Spacer()
                                }
                                .frame(maxWidth: .infinity)
                            } else {
                                ForEach(filteredPosts) { post in
                                    NavigationLink(destination: BlogPostView(post: post)) {
                                        VStack(alignment: .leading, spacing: 8) {
                                            Text(post.title)
                                                .font(.headline)
                                                .foregroundColor(.black)

                                            Text(post.category)
                                                .font(.subheadline)
                                                .foregroundColor(.gray)
                                        }
                                        .padding()
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .background(Color.white)
                                        .cornerRadius(16)
                                        .shadow(color: .gray.opacity(0.2), radius: 4, x: 0, y: 2)
                                    }
                                    .padding(.horizontal)
                                }
                            }
                        }
                        .padding(.top)
                    }
                }
                .onAppear {
                    firestoreManager.fetchPosts()
                }
            }
        }
    }
}
#Preview {
    BlogFeedView()
        .environmentObject(FirestoreManager())
}
