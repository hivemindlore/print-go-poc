//
//  MainTabView.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 30/09/2025.
//

import SwiftUI

struct MainTabView: View {
    
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Each tab has its own NavigationStack for internal navigation
            NavigationStack {
                PrintPage()
            }
            .tabItem {
                Label("Print", systemImage: "")
            }
            .tag(0)
            
            NavigationStack {
                OrderPage()
            }
            .tabItem {
                Label("Orders", systemImage: "")
            }
            .tag(1)
            
            NavigationStack {
                ShopsPage()
            }
            .tabItem {
                Label("Shops", systemImage: "")
            }
            .tag(2)
            
            NavigationStack {
                SettingsPage()
            }
            .tabItem {
                Label("Settings", systemImage: "")
            }
            .tag(3)
            
            NavigationStack {
                AccountPage()
            }
            .tabItem {
                Label("Account", systemImage: "")
            }
            .tag(4)
        }
        .tint(Color.main)
    }
}
