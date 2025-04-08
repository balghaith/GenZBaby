//
//  FirestoreManager.swift
//  genzbaby
//
//  Created by Abdullah Al Marzouq on 4/7/25.
//

// This is where we store the blogs using firebases' firestore feature
import Foundation
import FirebaseFirestore
import FirebaseAuth

class FirestoreManager: ObservableObject {
    private let db = Firestore.firestore()
    private let postsCollection = "posts"

    @Published var posts: [BlogPost] = []

    func addPost(title: String, content: String, category: String, imageURL: String? = nil) {
        guard let user = Auth.auth().currentUser else { return }

        let postData: [String: Any] = [
            "title": title,
            "content": content,
            "category": category,
            "imageURL": imageURL ?? "",
            "authorUID": user.uid,
            "timestamp": Timestamp(date: Date())
        ]

        db.collection(postsCollection).addDocument(data: postData) { error in
            if let error = error {
                print("Error adding post: \(error.localizedDescription)")
            } else {
                print("Post added successfully")
            }
        }
    }

    func deletePost(_ post: BlogPost) {
        db.collection(postsCollection).document(post.id ?? "").delete { error in
            if let error = error {
                print("Failed to delete post: \(error.localizedDescription)")
            } else {
                print("Post deleted successfully")
            }
        }
    }

    func fetchPosts() {
        db.collection(postsCollection)
            .order(by: "timestamp", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error fetching posts: \(error.localizedDescription)")
                    return
                }

                guard let documents = snapshot?.documents else {
                    self.posts = []
                    return
                }

                self.posts = documents.compactMap { doc -> BlogPost? in
                    let data = doc.data()
                    guard let title = data["title"] as? String,
                          let content = data["content"] as? String,
                          let category = data["category"] as? String,
                          let authorUID = data["authorUID"] as? String,
                          let timestamp = data["timestamp"] as? Timestamp else {
                        return nil
                    }

                    let imageURL = data["imageURL"] as? String
                    return BlogPost(
                        id: doc.documentID,
                        title: title,
                        content: content,
                        category: category,
                        imageURL: imageURL?.isEmpty == true ? nil : imageURL,
                        authorUID: authorUID,
                        timestamp: timestamp.dateValue()
                    )
                }
            }
    }
}
