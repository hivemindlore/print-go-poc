//
//  OrderPage.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 01/10/2025.
//
import SwiftUI

struct OrderPage: View {
    @EnvironmentObject var shopViewModel: ShopViewModel
    @StateObject private var orderViewModel = OrderViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            Text("Orders")
                .fontWeight(.bold)
                .font(.system(size: 30))
                .padding(.top, 40)
                .padding(.bottom, 20)
            
            if shopViewModel.selectedShops.isEmpty {
                Text("No shop selected")
                    .foregroundColor(.gray)
                    .padding(.bottom, 30)
            }
            
            ScrollView {
                VStack(spacing: 20) {
                    // Get filtered orders from ViewModel
                    let filteredOrders = orderViewModel.filteredOrders(for: shopViewModel.selectedShops)
                    
                    if !filteredOrders.isEmpty {
                        HStack {
                            Text("Printing \(filteredOrders.count) order\(filteredOrders.count == 1 ? "" : "s")")
                                .foregroundColor(.white)
                                .fontWeight(.bold)
                                .font(.system(size: 18))
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.yellow)
                        .cornerRadius(20)
                        .padding(.horizontal)
                    }
                    
                    // Order Cards
                    ForEach(filteredOrders.indices, id: \.self) { index in
                        OrderCard(order: filteredOrders[index], orderNumber: filteredOrders[index].id)
                            .padding(.horizontal)
                    }

                }
            }
            Spacer()
            // Time Filter Grid
            VStack(alignment: .leading, spacing: 15) {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 15) {
                    ForEach(OrderViewModel.TimeFilter.allCases, id: \.self) { filter in
                        CircleSelect(
                            title: filter.rawValue,
                            isSelected: orderViewModel.selectedTimeFilter == filter,
                            action: {
                                orderViewModel.setTimeFilter(filter)
                            }
                        )
                    }
                }
                .padding(.horizontal)
            }
        }
        .onAppear {
            Task {
                await orderViewModel.loadOrders()
            }
        }
    }
}

struct OrderCard: View {
    let order: Order
    let orderNumber: Int
    
    private var formattedPickupDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, d MMMM 'at' HH:mm"
        return formatter.string(from: order.pickUpOn)
    }
    
    private var formattedOrderDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, d MMMM, HH:mm"
        return formatter.string(from: order.orderedAt)
    }
    
    var body: some View {
        HStack {
            // Order number
            Text("\(orderNumber)")
                .font(.system(size: 20, weight: .bold))
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Client: \(order.consumer.firstName) \(order.consumer.lastName)")
                    .font(.system(size: 16, weight: .semibold))
                
                Text("Ordered at: \(formattedOrderDate)")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                
                Text("Shop: \(order.shop.name)")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
                
                Text("Pick up on \(formattedPickupDate)")
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Button(action: {
                // Handle print action
            }) {
                Text("PRINT")
                    .foregroundColor(.white)
                    .fontWeight(.bold)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
                    .background(Color.yellow)
                    .cornerRadius(20)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
    }
}

