//
//  printandgo_pocApp.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 29/09/2025.
//

import SwiftUI

@main
struct printandgo_pocApp: App {
    @StateObject private var authViewModel = AuthenticationViewModel()
    @StateObject private var shopViewModel = ShopViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
                .environmentObject(shopViewModel)
        }
    }
}

struct ContentView: View {
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    
    var body: some View {
        if authViewModel.isAuthed {
            MainTabView()
        } else {
            LoginPage()
        }
    }
}
