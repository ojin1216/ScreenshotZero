//
//  CategoryListView.swift
//  ScreenshotZero
//
//  Created by Claude on 12/1/25.
//

import SwiftUI

struct CategoryListView: View {
    let categories: [Category]

    var body: some View {
        List(categories) { category in
            NavigationLink(destination: ImageListView(category: category)) {
                CategoryRow(category: category)
            }
        }
        .navigationTitle("Categories")
    }
}

struct CategoryRow: View {
    let category: Category

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: category.iconName)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 40, height: 40)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(8)

            VStack(alignment: .leading, spacing: 4) {
                Text(category.name)
                    .font(.headline)
                Text("\(category.images.count) images")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    NavigationStack {
        CategoryListView(categories: Category.sampleCategories)
    }
}
