//
//  User.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 30/09/2025.
//

struct User {
    private(set) var email: String
    mutating func updateEmail(_ newEmail:String) {
        email = newEmail
    }
}
