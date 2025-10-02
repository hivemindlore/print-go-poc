import SwiftUI

enum AuthFieldTypes {
    case password
    case email
}

struct AuthTextField: View {
    @Binding var textfieldText: String
    let type: AuthFieldTypes
    
    var body: some View {
        Group {
            switch type {
            case .email:
                TextField("Enter your email address here", text: $textfieldText)
                    .padding()
                    .background(Color(.systemYellow).opacity(0.1))
                    .cornerRadius(100)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.clear, lineWidth: 0) 
                    )
                    .padding(.horizontal)
              
                    
            case .password:
                SecureField("Enter your password here", text: $textfieldText)
                    .padding()
                    .background(Color(.systemGray).opacity(0.1))
                    .cornerRadius(100)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.clear, lineWidth: 0)
                    )
                    .padding(.horizontal)
              
                
                
            }
        }
        .padding(.horizontal)
        .disableAutocorrection(true)
        .autocapitalization(.none)
    }
}
