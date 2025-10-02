//
//  ShopsPage.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 30/09/2025.
//
import SwiftUI

struct ShopsPage: View {
    @EnvironmentObject var viewModel: ShopViewModel
    
    var body: some View {
        
        if (viewModel.isLoading && !viewModel.isRefreshing) {
            VStack {
                Spacer()
                ProgressView()
                Spacer()
            }
        } else {
            VStack {
                Text("Shops")
                    .fontWeight(.bold)
                    .font(.system(size: 30))
                    .padding(.top, 40)
                
                VStack (alignment: .leading) {
                    
                    Text("Print orders from")
                        .fontWeight(.bold)
                        .font(.system(size: 20))
                        .padding()
            
                    
                    List {
                        ForEach(viewModel.shops) { shop in
                            HStack {
                                // Eigen circle checkmark
                                CircleSelect(title: "", isSelected: viewModel.isSelected(shop), action: { viewModel.toggleShop(shop) }, spacerOn: false)
                                
                                VStack(alignment: .leading) {
                                    Text(shop.name)
                                        .font(.headline)
                                    Text(shop.address)
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .listStyle(.plain)
                    .refreshable {
                        viewModel.refresh()
                        await viewModel.loadShops()
                    }
                    .onAppear {
                        if viewModel.shops.isEmpty {
                            Task {
                                await viewModel.loadShops()
                            }
                        }
                    }
                }
            }
        }
        
        
    }
}
