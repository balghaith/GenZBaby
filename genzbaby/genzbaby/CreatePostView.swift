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
        Form {
            Section(header: Text("Title")) {
                TextField("Enter title", text: $title)
            }

            Section(header: Text("Category")) {
                Picker("Select Category", selection: $selectedCategory) {
                    ForEach(categories, id: \.self) { category in
                        Text(category)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section(header: Text("Content")) {
                TextEditor(text: $content)
                    .frame(minHeight: 200)
            }

            Section(header: Text("Image URL")) {
                TextField("Paste image URL (e.g. from Imgur)", text: $imageURL)
                    .keyboardType(.URL)
                    .autocapitalization(.none)
            }

            Section {
                Button("Submit Post") {
                    firestoreManager.addPost(
                        title: title,
                        content: content,
                        category: selectedCategory,
                        imageURL: imageURL.isEmpty ? nil : imageURL
                    )
                }
            }
        }
        .navigationTitle("New Post")
    }
}

#Preview {
    CreatePostView()
        .environmentObject(FirestoreManager())
}
