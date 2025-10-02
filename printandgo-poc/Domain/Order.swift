//
//  Order.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 01/10/2025.
//
import Foundation

struct Consumer {
    var firstName: String
    var lastName: String
}

struct Order {
    var id: Int
    var consumer: Consumer
    var orderedAt: Date
    var pickUpOn: Date
    var shop: Shop
}
