//
//  drink.swift
//  HotChocoDelivery
//
//
//  drink.swift
//  HotChocoDelivery
//

import Foundation
import SwiftUI

struct drink: Identifiable {
    var id = UUID()
    var Name: String
    var Description: String
    var price: Double
    var size: Int          // 0 = small, 1 = medium, 2 = large
    var temperature: Int   // 1 = warm, 2 = hot, 3 = extra hot
    var toppings: [String]
    var isAvailable: Bool
    var imageName: String
}

struct data: Codable {
    var id: Int
    var status: Int        // 1 preparing, 2 out for delivery, 3 delivered, 4 cancelled
    var drinkName: String
    var Address: String
    var payment: Int       // 0 card, 1 paynow, 2 cash on delivery
    var placedAt: String
}

let colors = ["Classic", "Dark 70%", "White", "Peppermint", "Salted Caramel"]

let sizes = ["S", "M", "L"]

var CurrentUserName = "guest"
var lastOrderID: Int = 0
var DEBUG_MODE = true

func makeSampleMenu() -> [drink] {
    var menu: [drink] = []

    menu.append(drink(Name: "Classic Hot Chocolate",
                      Description: "Our house blend, steamed milk, 55% cocoa.",
                      price: 5.50,
                      size: 1,
                      temperature: 2,
                      toppings: ["Marshmallow"],
                      isAvailable: true,
                      imageName: "cup.and.saucer.fill"))

    menu.append(drink(Name: "Dark Velvet",
                      Description: "70% single origin, no sugar added.",
                      price: 6.80,
                      size: 1,
                      temperature: 3,
                      toppings: [],
                      isAvailable: true,
                      imageName: "cup.and.saucer.fill"))

    menu.append(drink(Name: "White Chocolate Cloud",
                      Description: "White chocolate with whipped cream.",
                      price: 6.20,
                      size: 2,
                      temperature: 1,
                      toppings: ["Whipped Cream"],
                      isAvailable: true,
                      imageName: "cup.and.saucer.fill"))

    menu.append(drink(Name: "Peppermint Mocha",
                      Description: "Seasonal. Peppermint and espresso.",
                      price: 7.00,
                      size: 1,
                      temperature: 2,
                      toppings: ["Whipped Cream", "Candy Cane"],
                      isAvailable: false,
                      imageName: "cup.and.saucer.fill"))

    menu.append(drink(Name: "Salted Caramel Cocoa",
                      Description: "Sea salt caramel drizzle.",
                      price: 6.90,
                      size: 2,
                      temperature: 2,
                      toppings: ["Caramel Drizzle", "Sea Salt"],
                      isAvailable: true,
                      imageName: "cup.and.saucer.fill"))

    return menu
}

