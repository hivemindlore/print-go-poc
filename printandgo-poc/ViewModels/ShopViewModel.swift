//
//  ShopViewModel.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 30/09/2025.
//
import Foundation

class ShopViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var isRefreshing: Bool = false
    @Published var apiError: String = ""
    @Published var shops: [Shop] = []
    @Published var selectedShopIDs: Set<UUID> = []
    
    private let service: ShopService
        
    init(service: ShopService = ShopService()) {
        self.service = service
    }
    
    // Computed property to get selected shops
    var selectedShops: [Shop] {
        shops.filter { selectedShopIDs.contains($0.id) }
    }
    
    @MainActor
    func loadShops() async {
        
        isLoading = true
        apiError = ""
        
        defer {
            isLoading = false
            isRefreshing = false
        }
        
        do {
            shops = try await service.fetchShops()
        } catch {
            apiError = "Failed to fetch shops, try again"
        }
    }
    
    func refresh() {
        isRefreshing = true
    }
    
    func toggleShop(_ shop: Shop) {
        if selectedShopIDs.contains(shop.id) {
            selectedShopIDs.remove(shop.id)
        } else {
            selectedShopIDs.insert(shop.id)
        }
    }
    
    func isSelected(_ shop: Shop) -> Bool {
        selectedShopIDs.contains(shop.id)
    }
    
}
