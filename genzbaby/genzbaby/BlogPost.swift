//
//  BlogPost.swift
//  genzbaby
//
//  Created by Abdullah and Bader on 3/28/25.
//

import Foundation
import FirebaseFirestore

struct BlogPost: Identifiable {
    var id: String? = nil
    var title: String
    var content: String
    var category: String
    var imageURL: String?
    var authorUID: String
    var timestamp: Date
}

extension BlogPost {
    static let samplePosts: [BlogPost] = [
        BlogPost(
            title: "Reflecting on the bastion of 2000's nostalgia: High School Musical",
            content: "The music, the drama, the Wildcats. Nothing hit harder in the 2000s.",
            category: "Movies",
            imageURL: nil,
            authorUID: "user1",
            timestamp: Date()
        ),
        BlogPost(
            title: "That's So Raven: Peak TV",
            content: "Vision powers + hilarious cast? Out of the box.",
            category: "TV Shows",
            imageURL: nil,
            authorUID: "user2",
            timestamp: Date()
        )
    ]
}
