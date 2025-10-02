//
//  LoginView.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 29/09/2025.
//

import SwiftUI


struct LoginPage: View {
    
    @EnvironmentObject var viewModel: AuthenticationViewModel
    
    @State private var isShowingSheet = false
    
    
    var body: some View {
        VStack {
            // Header with logo at the top
            Image(.logos)
                .resizable()
                .scaledToFit()
                .frame(height: 100)
                .padding(.top, 5)
                .padding(.horizontal, 200)
            
                
            Spacer()

            // Login content centered vertically
            VStack(spacing: 5) {
                Text("Print&Go")
                    .font(.system(size: 30))
                    .fontWeight(.bold)
                
                
                Text("Log in using your Bakeronline account")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.gray)
                    .font(.system(size: 16))
                    .padding(.bottom)
                
                Button (action: {
                    isShowingSheet.toggle()
                }){
                    Text("LOG IN")
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.main)
                        .cornerRadius(100)
                        .fontWeight(.bold)
                        .padding(.top, 15)
                }
                .padding(.horizontal)
                .loginSheet(isPresented: $isShowingSheet)
                
                Button("CREATE ACCOUNT", action: {
                    // Create account logica
                })
                .foregroundColor(Color.main)
                .fontWeight(.bold)
                .padding(.top, 15)
            }
            .padding()

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}


#Preview {
    LoginPage().environmentObject(AuthenticationViewModel())
}
