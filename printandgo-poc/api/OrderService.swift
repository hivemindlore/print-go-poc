//
//  OrderService.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 01/10/2025.
//

import Foundation

struct OrderService {
    func fetchOrders() async throws -> [Order] {
        
        //api call simuleren
        try await Task.sleep(nanoseconds: 2 * 1_000_000_000)
        
        return orders
    }
}
