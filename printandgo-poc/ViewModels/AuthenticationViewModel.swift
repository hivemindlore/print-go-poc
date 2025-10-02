//
//  AuthenticationViewModel.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 29/09/2025.
//
import Foundation

@MainActor
//@Observable: geen nood voor :ObservableObject en @Published (automatisch) maar is niet supported op oudere ios
class AuthenticationViewModel: ObservableObject {
    
    @Published var isAuthed: Bool = false
    
    @Published var isLoading: Bool = false
    
    @Published var email: String = ""
    @Published var password: String = ""
    
    @Published var emailError: String = ""
    @Published var passwordError: String = ""
    
    @Published var apiError: String = ""
    
    var userEmail: String {
        currentUser?.email ?? ""
    }
    
    var currentUser: User? = nil
    
    private let userService: UserService = UserService()
    
    
    func signIn() async {
        
        if (email.isEmpty) {
            emailError = "Please provide your email"
            return
        }
        
        if (password.isEmpty) {
            passwordError = "Please provide your password"
            return
        }
        
        isLoading = true
        
        defer {
            isLoading = false
        }
        
        do {
            currentUser = try await userService.fetchUser(email: email)
            password = ""
            email = ""
            clearErrors()
            isAuthed = true
        } catch {
            apiError = "Failed to fetch user"
        }
        

    }
    
    func logOut() {
        isAuthed = false
    }
    
    
    func clearErrors() {
        emailError = ""
        passwordError = ""
    }
    
    
}
