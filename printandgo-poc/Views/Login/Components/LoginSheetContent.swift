import SwiftUI

struct LoginSheetContent: View {
    @EnvironmentObject var viewModel: AuthenticationViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading) {
            
            Button(action: {
                viewModel.clearErrors()
                dismiss()
            }) {
                Image(systemName: "arrow.left")
                    .foregroundColor(.black)
                    .fontWeight(.bold)
            }.padding()
            

            VStack(spacing: 10) {
                Text("Log in")
                    .font(.system(size: 30))
                    .fontWeight(.bold)
                
                Text("EMAIL ADDRESS")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .foregroundColor(Color.main)
                    .padding()
                AuthTextField(textfieldText: $viewModel.email, type: AuthFieldTypes.email)
                if (!viewModel.emailError.isEmpty) {
                    Text(viewModel.emailError).foregroundColor(Color.red)
                }
                
                Text("PASSWORD")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                AuthTextField(textfieldText: $viewModel.password, type: AuthFieldTypes.password)
                if (!viewModel.passwordError.isEmpty) {
                    Text(viewModel.passwordError).foregroundColor(Color.red)
                }
                

                Button(action: {
                    Task {
                        await viewModel.signIn()
                        
                        // Dismiss the sheet als authentication lukt
                        if viewModel.isAuthed {
                            viewModel.clearErrors()
                            dismiss()
                        }
                    }
    
                    
                }) {
                    HStack {
                        Image(systemName: "lock.fill")
                            .font(.system(size: 25))
                            .padding(.trailing, 10)
                        Text("LOG IN")
                            .fontWeight(.bold)
                            .font(.system(size: 20))
                    }
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.main)
                    .cornerRadius(100)
                    .padding(.top, 20)
                }
                if viewModel.isLoading {
                    ProgressView()
                }
            }
            .padding(.horizontal)

            Spacer()
        }
        .onChange(of: viewModel.isAuthed) { _, newValue in
            if newValue {
                dismiss()
            }
        }
    }
}

#Preview {
    LoginSheetContent()
}

extension View {
    func loginSheet(
        isPresented: Binding<Bool>
    ) -> some View {
        self.sheet(isPresented: isPresented) {
            LoginSheetContent()
        }
    }
}
