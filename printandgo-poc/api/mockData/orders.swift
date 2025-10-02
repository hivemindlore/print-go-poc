//
//  orders.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 01/10/2025.
//

import Foundation

let calendar = Calendar.current
let now = Date()

// Helper to add days to the current date
func daysFromNow(_ days: Int) -> Date {
    return calendar.date(byAdding: .day, value: days, to: now)!
}

// 3 shops uit de mockdata
let shop1 = shops[0]  // Ben's Bakery
let shop2 = shops[1]  // Ben's Second Bakery
let shop3 = shops[10] // Maison Delacroix

let orders = [
    Order(
        id: 1,
        consumer: Consumer(firstName: "Kevin", lastName: "Vermeulen"),
        orderedAt: now,
        pickUpOn: daysFromNow(2),
        shop: shop1
    ),
    Order(
        id: 2,
        consumer: Consumer(firstName: "Emma", lastName: "Johnson"),
        orderedAt: daysFromNow(-1),
        pickUpOn: daysFromNow(1),
        shop: shop2
    ),
    Order(
        id: 3,
        consumer: Consumer(firstName: "Liam", lastName: "Smith"),
        orderedAt: daysFromNow(-3),
        pickUpOn: daysFromNow(0),
        shop: shop3
    )
]
