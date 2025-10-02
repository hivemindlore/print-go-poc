//  AccountPage.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 30/09/2025.
//

import SwiftUI

struct AccountPage: View {
    
    @EnvironmentObject var viewModel: AuthenticationViewModel
    
    var body: some View {
        VStack {
            Text("My account")
                .padding(.bottom)
                .fontWeight(.bold)
                .font(.system(size: 25))
                .padding(.top, 45)
            
            Text(viewModel.userEmail)
                .foregroundColor(Color.main)
            
            Button(action: {
                viewModel.logOut()
            }) {
                HStack {
                    Image(systemName: "rectangle.portrait.and.arrow.right")

                        .font(.system(size: 25))
                    Text("Log out")
                        .fontWeight(.bold)
                        .font(.system(size: 20))
                }.foregroundColor(.black)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Spacer()
        }
        .padding(.horizontal)
    }
}
