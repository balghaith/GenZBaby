//
//  CreatePostView.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import SwiftUI
import PhotosUI

struct CreatePostView: View {
    @State private var selectedImage: UIImage?
    @State private var imageItem: PhotosPickerItem?
    @State private var title = ""
    @State private var content = ""
    @State private var selectedCategory = "TV Show"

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
            
            Section(header: Text("Image")) {
                PhotosPicker(
                    selection: $imageItem,
                    matching: .images,
                    photoLibrary: .shared()
                ) {
                    if let image = selectedImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 200)
                            .clipped()
                            .cornerRadius(10)
                    } else {
                        ZStack {
                            RoundedRectangle(cornerRadius: 10)
                                .strokeBorder(style: StrokeStyle(lineWidth: 2, dash: [5]))
                                .frame(height: 200)
                            Text("Tap to select an image")
                                .foregroundColor(.gray)
                        }
                    }
                }
            }

            Button("Submit Post") {
                print("Test if its in the right category: \(selectedCategory)")
            }
        }
        .navigationTitle("New Post")
    }
}
#Preview {
    CreatePostView()
}
