//
//  AuthView.swift
//  weather_app
//
//  Created by Dave Mandi on 4/12/26.
//


import SwiftUI

struct AuthView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    @State private var email = ""
    @State private var password = ""
    @State private var isLoginMode = true

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text(isLoginMode ? "Login" : "Create Account")
                    .font(.largeTitle)
                    .bold()

                TextField("Email", text: $email)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .keyboardType(.emailAddress)
                    .textFieldStyle(.roundedBorder)

                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)

                if !authViewModel.errorMessage.isEmpty {
                    Text(authViewModel.errorMessage)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                }

                if authViewModel.isLoading {
                    ProgressView()
                }

                Button(isLoginMode ? "Login" : "Sign Up") {
                    Task {
                        if isLoginMode {
                            await authViewModel.signIn(email: email, password: password)
                        } else {
                            await authViewModel.signUp(email: email, password: password)
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(email.isEmpty || password.isEmpty)

                Button(isLoginMode ? "Need an account? Sign Up" : "Already have an account? Login") {
                    isLoginMode.toggle()
                    authViewModel.errorMessage = ""
                }
            }
            .padding()
        }
    }
}

#Preview {
    AuthView()
        .environmentObject(AuthViewModel())
}
