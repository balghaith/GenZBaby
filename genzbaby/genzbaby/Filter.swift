//
//  Filter.swift
//  genzbaby
//
//  Created by Bader Al Ghaith on 01/04/2025.
//



import SwiftUI

struct FilterView: View {
    @Binding var selectedFilters: [String]

    let categories = ["TV Show", "Song", "Movie"]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                // "All" button
                Button(action: {
                    selectedFilters.removeAll()
                }) {
                    Text("All")
                        .padding(.vertical, 8)
                        .padding(.horizontal, 14)
                        .background(selectedFilters.isEmpty ? Color.blue.opacity(0.8) : Color.gray.opacity(0.2))
                        .foregroundColor(selectedFilters.isEmpty ? .white : .primary)
                        .cornerRadius(20)
                }

                // Multi-select buttons
                ForEach(categories, id: \.self) { category in
                    Button(action: {
                        if selectedFilters.contains(category) {
                            selectedFilters.removeAll { $0 == category }
                        } else {
                            selectedFilters.append(category)
                        }
                    }) {
                        Text(category)
                            .padding(.vertical, 8)
                            .padding(.horizontal, 14)
                            .background(selectedFilters.contains(category) ? Color.blue.opacity(0.8) : Color.gray.opacity(0.2))
                            .foregroundColor(selectedFilters.contains(category) ? .white : .primary)
                            .cornerRadius(20)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    FilterView(selectedFilters: .constant([]))
}
