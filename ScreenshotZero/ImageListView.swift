//
//  ImageListView.swift
//  ScreenshotZero
//
//  Created by Claude on 12/1/25.
//

import SwiftUI

struct ImageListView: View {
    let category: Category
    @State private var selectedImages: Set<UUID> = []
    @State private var isSelectionMode: Bool = false

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        VStack(spacing: 0) {
            if isSelectionMode && !selectedImages.isEmpty {
                SelectionBar(
                    selectedCount: selectedImages.count,
                    onClear: { selectedImages.removeAll() },
                    onAction: { handleSelectedImages() }
                )
            }

            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(category.images) { image in
                        ImageGridItem(
                            image: image,
                            isSelected: selectedImages.contains(image.id),
                            isSelectionMode: isSelectionMode,
                            onTap: {
                                handleImageTap(image)
                            },
                            onLongPress: {
                                enableSelectionMode(with: image)
                            }
                        )
                    }
                }
                .padding()
            }
        }
        .navigationTitle(category.name)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    toggleSelectionMode()
                }) {
                    Text(isSelectionMode ? "Cancel" : "Select")
                }
            }
        }
    }

    private func handleImageTap(_ image: ImageItem) {
        if isSelectionMode {
            toggleSelection(for: image)
        } else {
            // Single image tap - could navigate to detail view
            print("Tapped: \(image.name)")
        }
    }

    private func toggleSelection(for image: ImageItem) {
        if selectedImages.contains(image.id) {
            selectedImages.remove(image.id)
        } else {
            selectedImages.insert(image.id)
        }
    }

    private func enableSelectionMode(with image: ImageItem) {
        isSelectionMode = true
        selectedImages.insert(image.id)
    }

    private func toggleSelectionMode() {
        isSelectionMode.toggle()
        if !isSelectionMode {
            selectedImages.removeAll()
        }
    }

    private func handleSelectedImages() {
        let selectedImageNames = category.images
            .filter { selectedImages.contains($0.id) }
            .map { $0.name }
        print("Selected images: \(selectedImageNames)")
        // TODO: Implement action for selected images
    }
}

struct ImageGridItem: View {
    let image: ImageItem
    let isSelected: Bool
    let isSelectionMode: Bool
    let onTap: () -> Void
    let onLongPress: () -> Void

    var body: some View {
        Button(action: onTap) {
            ZStack(alignment: .topTrailing) {
                VStack(spacing: 8) {
                    Image(systemName: image.imageName)
                        .font(.system(size: 40))
                        .foregroundColor(.blue)
                        .frame(height: 60)

                    Text(image.name)
                        .font(.caption)
                        .foregroundColor(.primary)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(isSelected ? Color.blue.opacity(0.15) : Color(.systemGray6))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(isSelected ? Color.blue : Color.clear, lineWidth: 2)
                )

                if isSelectionMode {
                    SelectionIndicator(isSelected: isSelected)
                        .padding(8)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
        .onLongPressGesture {
            onLongPress()
        }
    }
}

struct SelectionIndicator: View {
    let isSelected: Bool

    var body: some View {
        ZStack {
            Circle()
                .fill(isSelected ? Color.blue : Color.white)
                .frame(width: 24, height: 24)

            Circle()
                .stroke(isSelected ? Color.blue : Color.gray, lineWidth: 2)
                .frame(width: 24, height: 24)

            if isSelected {
                Image(systemName: "checkmark")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.white)
            }
        }
    }
}

struct SelectionBar: View {
    let selectedCount: Int
    let onClear: () -> Void
    let onAction: () -> Void

    var body: some View {
        HStack {
            Button(action: onClear) {
                Text("Clear")
                    .foregroundColor(.red)
            }

            Spacer()

            Text("\(selectedCount) selected")
                .font(.headline)

            Spacer()

            Button(action: onAction) {
                HStack(spacing: 4) {
                    Image(systemName: "checkmark.circle.fill")
                    Text("Done")
                }
                .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.1), radius: 2, y: 2)
    }
}

#Preview {
    NavigationStack {
        ImageListView(category: Category.sampleCategories[0])
    }
}
