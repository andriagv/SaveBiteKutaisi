//
//  MockData.swift
//  SaveBiteKutaisi
//
//  Created by GPT-5 Codex on 13.11.25.
//

import Foundation
import CoreLocation

enum MockData {
    static let baseRegion = Location(latitude: 42.2679, longitude: 42.7168)

    static let restaurants: [Restaurant] = {
        [
            Restaurant(
                id: UUID(),
                name: "Bread House",
                nameGeo: "პურის სახლი",
                category: .bakery,
                rating: 4.7,
                distance: 0.4,
                imageName: "puri",
                location: Location(latitude: 42.2695, longitude: 42.7069),
                address: "Freedom Square, Kutaisi",
                addressGeo: "თავისუფლების მოედანი, ქუთაისი"
            ),
            Restaurant(
                id: UUID(),
                name: "Iveria Restaurant",
                nameGeo: "ივერია",
                category: .georgian,
                rating: 4.8,
                distance: 0.9,
                imageName: "iveria",
                location: Location(latitude: 42.2674, longitude: 42.7092),
                address: "Rustaveli Avenue 12",
                addressGeo: "რუსთაველის გამზირი 12"
            ),
            Restaurant(
                id: UUID(),
                name: "Coffee Lab",
                nameGeo: "Coffee Lab",
                category: .cafe,
                rating: 4.6,
                distance: 1.2,
                imageName: "coffee_lab",
                location: Location(latitude: 42.2671, longitude: 42.7114),
                address: "Near White Bridge",
                addressGeo: "თეთრი ხიდის მიმდებარედ"
            ),
            Restaurant(
                id: UUID(),
                name: "Bakery Delight",
                nameGeo: "საცხობი",
                category: .bakery,
                rating: 4.4,
                distance: 1.0,
                imageName: "bakery",
                location: Location(latitude: 42.2648, longitude: 42.7118),
                address: "Tsereteli Street 18",
                addressGeo: "წერეთლის ქუჩა 18"
            ),
            Restaurant(
                id: UUID(),
                name: "Pizza House",
                nameGeo: "პიცა ჰაუსი",
                category: .restaurant,
                rating: 4.3,
                distance: 1.6,
                imageName: "pica",
                location: Location(latitude: 42.2684, longitude: 42.7199),
                address: "Chavchavadze Avenue 4",
                addressGeo: "ჩავჩავაძის გამზირი 4"
            ),
            Restaurant(
                id: UUID(),
                name: "Green Market Deli",
                nameGeo: "Green Market Deli",
                category: .grocery,
                rating: 4.5,
                distance: 2.1,
                imageName: "green_market",
                location: Location(latitude: 42.2713, longitude: 42.7206),
                address: "Kutaisi Central Market",
                addressGeo: "ქუთაისის ცენტრალური ბაზარი"
            ),
            Restaurant(
                id: UUID(),
                name: "Khachapuri House",
                nameGeo: "ხაჭაპურის სახლი",
                category: .georgian,
                rating: 4.9,
                distance: 0.7,
                imageName: "xawapuri",
                location: Location(latitude: 42.2661, longitude: 42.7134),
                address: "Pushkin Street 6",
                addressGeo: "პუშკინის ქუჩა 6"
            ),
            Restaurant(
                id: UUID(),
                name: "Sushi Point",
                nameGeo: "Sushi Point",
                category: .asian,
                rating: 4.2,
                distance: 2.3,
                imageName: "sushi",
                location: Location(latitude: 42.2717, longitude: 42.7054),
                address: "Nikea Street 8",
                addressGeo: "ნიკეას ქუჩა 8"
            ),
            Restaurant(
                id: UUID(),
                name: "Sweet Boutique",
                nameGeo: "Sweet Boutique",
                category: .bakery,
                rating: 4.8,
                distance: 1.1,
                imageName: "namcxvari",
                location: Location(latitude: 42.2705, longitude: 42.7096),
                address: "Akaki Tsereteli Street 5",
                addressGeo: "აკაკი წერეთლის ქუჩა 5"
            ),
            Restaurant(
                id: UUID(),
                name: "Grill House",
                nameGeo: "მწვადის სახლი",
                category: .restaurant,
                rating: 4.4,
                distance: 2.8,
                imageName: "mwvadi",
                location: Location(latitude: 42.2751, longitude: 42.7172),
                address: "Gelati Street 2",
                addressGeo: "გელათის ქუჩა 2"
            )
        ]
    }()

    static let packages: [FoodPackage] = {
        let restaurantsByName = Dictionary(uniqueKeysWithValues: restaurants.map { ($0.name, $0) })

        func reviews(for restaurant: Restaurant) -> [Review] {
            [
                Review(author: "Ana K.", comment: "Amazing value and super fresh!", rating: 4.8, dateDescription: "2d ago"),
                Review(author: "Giorgi B.", comment: "Friendly staff and delicious surprise box.", rating: 4.5, dateDescription: "5d ago"),
                Review(author: "Nino M.", comment: "Loved the eco-friendly packaging.", rating: 4.7, dateDescription: "1w ago")
            ]
        }

        return [
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Bread House"]!,
                description: "Fresh Bread & Pastries",
                descriptionGeo: "ახალი პური და ნამცხვრები",
                originalPrice: 12,
                salePrice: 4,
                pickupStart: "17:00",
                pickupEnd: "19:00",
                itemsLeft: 3,
                images: ["puri"],
                allergens: ["Gluten", "Eggs", "Milk"],
                whatYouMightGet: ["Ciabatta", "Croissant", "Cheese Bread"],
                reviews: reviews(for: restaurantsByName["Bread House"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Iveria Restaurant"]!,
                description: "Traditional Georgian Feast",
                descriptionGeo: "ქართულ ტრადიციული სუფრა",
                originalPrice: 20,
                salePrice: 8,
                pickupStart: "18:00",
                pickupEnd: "20:00",
                itemsLeft: 5,
                images: ["iveria_package_1", "iveria_package_2"],
                allergens: ["Milk", "Nuts"],
                whatYouMightGet: ["Khinkali", "Khachapuri", "Pkhali"],
                reviews: reviews(for: restaurantsByName["Iveria Restaurant"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Coffee Lab"]!,
                description: "Sandwiches & Pastries",
                descriptionGeo: "სენდვიჩები და ნამცხვრები",
                originalPrice: 10,
                salePrice: 3,
                pickupStart: "16:00",
                pickupEnd: "19:30",
                itemsLeft: 2,
                images: ["coffee_package_1", "coffee_package_2"],
                allergens: ["Gluten", "Soy"],
                whatYouMightGet: ["Mocha Cake", "Club Sandwich", "Veggie Wrap"],
                reviews: reviews(for: restaurantsByName["Coffee Lab"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Bakery Delight"]!,
                description: "End of Day Baked Goods",
                descriptionGeo: "საღამოს საცხობის ნაკრები",
                originalPrice: 15,
                salePrice: 5,
                pickupStart: "19:00",
                pickupEnd: "21:00",
                itemsLeft: 4,
                images: ["bakery_package_1", "bakery_package_2"],
                allergens: ["Gluten", "Milk"],
                whatYouMightGet: ["Chocolate Cake", "Honey Pastry", "Cinnamon Rolls"],
                reviews: reviews(for: restaurantsByName["Bakery Delight"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Pizza House"]!,
                description: "Pizza Surprise Box",
                descriptionGeo: "პიცის სიურპრიზ ბოქსი",
                originalPrice: 18,
                salePrice: 6,
                pickupStart: "18:30",
                pickupEnd: "21:00",
                itemsLeft: 6,
                images: ["pica"],
                allergens: ["Gluten", "Milk"],
                whatYouMightGet: ["Pepperoni Slice", "Veggie Pizza", "Cheese Sticks"],
                reviews: reviews(for: restaurantsByName["Pizza House"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Green Market Deli"]!,
                description: "Fresh Produce Mix",
                descriptionGeo: "ახალი ბოსტნეული",
                originalPrice: 12,
                salePrice: 4,
                pickupStart: "15:00",
                pickupEnd: "18:00",
                itemsLeft: 3,
                images: ["deli_package_1", "deli_package_2"],
                allergens: ["Nuts"],
                whatYouMightGet: ["Seasonal Vegetables", "Fresh Herbs", "Fruit Basket"],
                reviews: reviews(for: restaurantsByName["Green Market Deli"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Khachapuri House"]!,
                description: "Cheese Bread Selection",
                descriptionGeo: "ხაჭაპურის არჩევანი",
                originalPrice: 14,
                salePrice: 5,
                pickupStart: "17:30",
                pickupEnd: "20:00",
                itemsLeft: 2,
                images: ["xawapuri"],
                allergens: ["Gluten", "Milk"],
                whatYouMightGet: ["Megruli Khachapuri", "Imeruli Khachapuri", "Mini Lobiani"],
                reviews: reviews(for: restaurantsByName["Khachapuri House"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Sushi Point"]!,
                description: "Sushi & Rolls Mix",
                descriptionGeo: "სუში და როლების ნაკრები",
                originalPrice: 28,
                salePrice: 10,
                pickupStart: "18:00",
                pickupEnd: "20:30",
                itemsLeft: 3,
                images: ["sushi"],
                allergens: ["Fish", "Soy", "Shellfish"],
                whatYouMightGet: ["California Roll", "Salmon Nigiri", "Tempura Roll"],
                reviews: reviews(for: restaurantsByName["Sushi Point"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Sweet Boutique"]!,
                description: "Dessert Surprise",
                descriptionGeo: "დესერტის სიურპრიზი",
                originalPrice: 13,
                salePrice: 4,
                pickupStart: "19:30",
                pickupEnd: "21:00",
                itemsLeft: 1,
                images: ["namcxvari"],
                allergens: ["Gluten", "Eggs", "Nuts"],
                whatYouMightGet: ["Mini Cakes", "Macarons", "Chocolate Mousse"],
                reviews: reviews(for: restaurantsByName["Sweet Boutique"]!)
            ),
            FoodPackage(
                id: UUID(),
                restaurant: restaurantsByName["Grill House"]!,
                description: "Grilled Meat & Sides",
                descriptionGeo: "მწვადი და გარნირი",
                originalPrice: 20,
                salePrice: 7,
                pickupStart: "19:00",
                pickupEnd: "21:30",
                itemsLeft: 5,
                images: ["mwvadi"],
                allergens: ["Sesame"],
                whatYouMightGet: ["Pork Skewers", "Grilled Vegetables", "Potato Wedges"],
                reviews: reviews(for: restaurantsByName["Grill House"]!)
            )
        ]
    }()

    static let activeOrders: [Order] = [
        Order(
            id: "SAV-4821",
            package: packages[0],
            date: Date().addingTimeInterval(-3600),
            status: .ready,
            pickupMethod: .pickup,
            qrCodeValue: "SAV-4821-BREADHOUSE",
            deliveryProvider: nil
        ),
        Order(
            id: "SAV-4719",
            package: packages[3],
            date: Date().addingTimeInterval(-7200),
            status: .inTransit,
            pickupMethod: .delivery,
            qrCodeValue: "SAV-4719-DELIVERY",
            deliveryProvider: .glovo
        )
    ]

    static let pastOrders: [Order] = [
        Order(id: "SAV-4612", package: packages[1], date: Date().addingTimeInterval(-86400 * 2), status: .completed, pickupMethod: .pickup, qrCodeValue: "SAV-4612", deliveryProvider: nil),
        Order(id: "SAV-4503", package: packages[2], date: Date().addingTimeInterval(-86400 * 4), status: .completed, pickupMethod: .pickup, qrCodeValue: "SAV-4503", deliveryProvider: nil),
        Order(id: "SAV-4407", package: packages[4], date: Date().addingTimeInterval(-86400 * 6), status: .completed, pickupMethod: .delivery, qrCodeValue: "SAV-4407", deliveryProvider: .wolt),
        Order(id: "SAV-4311", package: packages[5], date: Date().addingTimeInterval(-86400 * 8), status: .completed, pickupMethod: .pickup, qrCodeValue: "SAV-4311", deliveryProvider: nil),
        Order(id: "SAV-4207", package: packages[6], date: Date().addingTimeInterval(-86400 * 12), status: .completed, pickupMethod: .pickup, qrCodeValue: "SAV-4207", deliveryProvider: nil),
        Order(id: "SAV-4195", package: packages[7], date: Date().addingTimeInterval(-86400 * 14), status: .completed, pickupMethod: .delivery, qrCodeValue: "SAV-4195", deliveryProvider: .glovo),
        Order(id: "SAV-4150", package: packages[8], date: Date().addingTimeInterval(-86400 * 16), status: .completed, pickupMethod: .pickup, qrCodeValue: "SAV-4150", deliveryProvider: nil)
    ]
}

