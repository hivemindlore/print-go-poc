//
//  Shop.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 30/09/2025.
//

import Foundation

struct Shop: Equatable, Identifiable, Hashable {
    let id: UUID
    let name: String
    let address: String
    
    init(id: UUID = UUID(), name: String, address: String) {
        self.id = id
        self.name = name
        self.address = address
    }
}
