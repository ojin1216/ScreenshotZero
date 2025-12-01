//
//  Models.swift
//  ScreenshotZero
//
//  Created by Claude on 12/1/25.
//

import Foundation

struct ImageItem: Identifiable, Hashable {
    let id: UUID
    let name: String
    let imageName: String

    init(id: UUID = UUID(), name: String, imageName: String) {
        self.id = id
        self.name = name
        self.imageName = imageName
    }
}

struct Category: Identifiable {
    let id: UUID
    let name: String
    let iconName: String
    let images: [ImageItem]

    init(id: UUID = UUID(), name: String, iconName: String, images: [ImageItem]) {
        self.id = id
        self.name = name
        self.iconName = iconName
        self.images = images
    }
}

// Sample data for demonstration
extension Category {
    static let sampleCategories: [Category] = [
        Category(
            name: "Nature",
            iconName: "leaf.fill",
            images: [
                ImageItem(name: "Mountain", imageName: "mountain.2.fill"),
                ImageItem(name: "Beach", imageName: "beach.umbrella.fill"),
                ImageItem(name: "Forest", imageName: "tree.fill"),
                ImageItem(name: "Sunset", imageName: "sun.horizon.fill"),
                ImageItem(name: "Lake", imageName: "water.waves"),
                ImageItem(name: "Flower", imageName: "camera.macro")
            ]
        ),
        Category(
            name: "Animals",
            iconName: "pawprint.fill",
            images: [
                ImageItem(name: "Cat", imageName: "cat.fill"),
                ImageItem(name: "Dog", imageName: "dog.fill"),
                ImageItem(name: "Bird", imageName: "bird.fill"),
                ImageItem(name: "Fish", imageName: "fish.fill"),
                ImageItem(name: "Rabbit", imageName: "hare.fill"),
                ImageItem(name: "Turtle", imageName: "tortoise.fill")
            ]
        ),
        Category(
            name: "Sports",
            iconName: "sportscourt.fill",
            images: [
                ImageItem(name: "Soccer", imageName: "soccerball"),
                ImageItem(name: "Basketball", imageName: "basketball.fill"),
                ImageItem(name: "Tennis", imageName: "tennis.racket"),
                ImageItem(name: "Football", imageName: "football.fill"),
                ImageItem(name: "Baseball", imageName: "baseball.fill"),
                ImageItem(name: "Golf", imageName: "figure.golf")
            ]
        ),
        Category(
            name: "Food",
            iconName: "fork.knife",
            images: [
                ImageItem(name: "Pizza", imageName: "circle.grid.3x3.fill"),
                ImageItem(name: "Coffee", imageName: "cup.and.saucer.fill"),
                ImageItem(name: "Cake", imageName: "birthday.cake.fill"),
                ImageItem(name: "Apple", imageName: "apple.logo"),
                ImageItem(name: "Carrot", imageName: "carrot.fill"),
                ImageItem(name: "Ice Cream", imageName: "takeoutbag.and.cup.and.straw.fill")
            ]
        ),
        Category(
            name: "Travel",
            iconName: "airplane",
            images: [
                ImageItem(name: "Paris", imageName: "building.columns.fill"),
                ImageItem(name: "Beach Resort", imageName: "beach.umbrella.fill"),
                ImageItem(name: "Mountain Trip", imageName: "mountain.2.fill"),
                ImageItem(name: "City Tour", imageName: "building.2.fill"),
                ImageItem(name: "Camping", imageName: "tent.fill"),
                ImageItem(name: "Cruise", imageName: "ferry.fill")
            ]
        )
    ]
}
