//
//  PrintPage.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 01/10/2025.
//

import SwiftUI

struct PrintPage: View {
    @EnvironmentObject var shopViewModel: ShopViewModel
    
    var body: some View {
        
        VStack {
            Text("Print&Go")
                .fontWeight(.bold)
                .font(.system(size: 30))
                .padding(.top, 40)
            
            VStack (alignment: .leading) {
                Text("Shop")
                    .fontWeight(.bold)
                    .padding()
                List {
                    ForEach(shopViewModel.selectedShops) {shop in
                        VStack(alignment: .leading) {
                            Text(shop.name)
                                .font(.headline)
                            Text(shop.address)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                }
                .listStyle(.plain)
            }
        }
    }
}
