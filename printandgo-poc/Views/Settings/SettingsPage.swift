//
//  SettingsPage.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 29/09/2025.
//

import SwiftUI


struct SettingsPage: View {
    
    @State var isOn: Bool = true
    
    var body: some View {
        VStack (spacing: 20) {
            Text("settings")
                .fontWeight(.bold)
                .font(.system(size: 30))
                .padding(.top, 40)
                .padding(.bottom, 20)
            VStack (alignment: .leading) {
                Text("Ticket settings")
                    .fontWeight(.bold)
                    .font(.system(size: 23))
                
                Toggle(isOn: $isOn) {
                        Text("Show option titles")
                }.tint(Color.main)
            }
            Spacer()
        
        }
        .padding()
        .multilineTextAlignment(.leading)
    }
}

#Preview {
    SettingsPage()
}

