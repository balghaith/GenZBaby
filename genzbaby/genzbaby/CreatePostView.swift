//
//  CreatePostView.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import SwiftUI

struct CreatePostView: View {
    @State private var title = ""
    @State private var content = ""
    @State private var selectedCategory = "TV Show"
    @State private var imageURL = ""
    @EnvironmentObject var firestoreManager: FirestoreManager

    let categories = ["TV Show", "Song", "Movie"]

    var body: some View {
        ZStack {
            Color("MintBackground").ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Title
                    TextField("Post Title", text: $title)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)

                    Text("Category")
                        .font(.subheadline)
                        .bold()

                    HStack {
                        ForEach(categories, id: \.self) { category in
                            Button(action: {
                                selectedCategory = category
                            }) {
                                Text(category)
                                    .fontWeight(.semibold)
                                    .padding(.vertical, 8)
                                    .padding(.horizontal, 14)
                                    .background(selectedCategory == category ? Color("LavenderAccent") : Color("BlueAccent"))
                                    .foregroundColor(.black)
                                    .clipShape(Capsule())
                            }
                        }
                    }

                    Text("Content")
                        .font(.subheadline)
                        .bold()

                    TextEditor(text: $content)
                        .frame(minHeight: 160)
                        .padding(8)
                        .background(Color.white)
                        .cornerRadius(10)

                    Text("Image URL (optional)")
                        .font(.subheadline)
                        .bold()

                    TextField("Paste an image URL (e.g. from Imgur)", text: $imageURL)
                        .keyboardType(.URL)
                        .autocapitalization(.none)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)

                    Text("Note: You must paste an image URL. Uploaded previews are not saved. This is the past not the future smh * rolls eyes *.")
                        .font(.footnote)
                        .foregroundColor(.gray)
                    
                    Button(action: {
                        firestoreManager.addPost(
                            title: title,
                            content: content,
                            category: selectedCategory,
                            imageURL: imageURL.isEmpty ? nil : imageURL
                        )
                    }) {
                        Text("Submit Post")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color("BlueAccent"))
                            .foregroundColor(.black)
                            .cornerRadius(12)
                    }
                    .padding(.top, 12)
                }
                .padding()
            }
        }
        .navigationTitle("New Post")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    CreatePostView()
        .environmentObject(FirestoreManager())
}
