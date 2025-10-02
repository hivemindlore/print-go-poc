//
//  ShopService.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 30/09/2025.
//

struct ShopService {
    
    func fetchShops() async throws -> [Shop] {
        try await Task.sleep(nanoseconds: 2 * 1_000_000_000)
        return shops
    }
}
