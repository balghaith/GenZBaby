//
//  Filter.swift
//  genzbaby
//
//  Created by Bader Al Ghaith on 01/04/2025.
//



import SwiftUI

struct FilterView: View {
    @Binding var FilterChoice: String?
    let categories: [String]
    
    var body: some View {
        HStack {
            Button("All") {
                FilterChoice = nil
            }
            .buttonStyle(.borderedProminent)
            .tint(FilterChoice == nil ? Color.blue : Color.gray.opacity(0.3))


            
            ForEach(categories, id: \.self) { category in
                Button(category) {
                    FilterChoice = category
                }
                .buttonStyle(.borderedProminent)
                .tint(FilterChoice == nil ? Color.blue : Color.gray.opacity(0.3))
                
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    FilterView(FilterChoice: .constant(nil), categories: ["Movies", "TV Shows", "Songs"])
}
