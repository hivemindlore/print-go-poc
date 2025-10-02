//
//  OrderViewModel.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 01/10/2025.
//

import Foundation

class OrderViewModel: ObservableObject {
    
    @Published var orders: [Order] = []
    @Published var isLoading: Bool = false
    @Published var apiError: String = ""
    @Published var selectedTimeFilter: TimeFilter = .later
    
    private let service = OrderService()
    
    
    enum TimeFilter: String, CaseIterable {
        case today = "Today"
        case yesterday = "Yesterday"
        case later = "Later"
        case tomorrow = "Tomorrow"
        case thisMonth = "This month"
        case lastMonth = "Last month"
    }

    func filteredOrders(for selectedShops: [Shop]) -> [Order] {
        let shopFilteredOrders = orders.filter { order in
            selectedShops.contains(where: { $0.id == order.shop.id })
        }
        
        return shopFilteredOrders.filter { order in
            switch selectedTimeFilter {
            case .today:
                return Calendar.current.isDateInToday(order.pickUpOn)
            case .yesterday:
                return Calendar.current.isDateInYesterday(order.pickUpOn)
            case .tomorrow:
                return Calendar.current.isDateInTomorrow(order.pickUpOn)
            case .later:
                let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
                return order.pickUpOn > tomorrow
            case .thisMonth:
                return Calendar.current.isDate(order.pickUpOn, equalTo: Date(), toGranularity: .month)
            case .lastMonth:
                let lastMonth = Calendar.current.date(byAdding: .month, value: -1, to: Date())!
                return Calendar.current.isDate(order.pickUpOn, equalTo: lastMonth, toGranularity: .month)
            }
        }
    }
    
    func setTimeFilter(_ filter: TimeFilter) {
        selectedTimeFilter = filter
    }
    
    @MainActor
    func loadOrders() async {
        isLoading = true
        apiError = ""
        
        defer {
            isLoading = false
        }
        
        do {
            orders = try await service.fetchOrders()
        } catch {
            apiError = "Failed to fetch orders"
        }
    }
}
