//
//  UserService.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 01/10/2025.
//



struct UserService {
    func fetchUser(email: String) async throws -> User {
        try await Task.sleep(nanoseconds: 2 * 1_000_000_000)
        return User(email: email)
    }
}
