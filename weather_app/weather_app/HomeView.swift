//
//  HomeView.swift
//  weather_app
//
//  Created by Dave Mandi on 4/12/26.
//


import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Welcome")
                    .font(.largeTitle)
                    .bold()

                if let email = authViewModel.user?.email {
                    Text("Logged in as \(email)")
                        .foregroundColor(.secondary)
                }

                NavigationLink("View LA County Weather") {
                    CityListView()
                }
                .buttonStyle(.borderedProminent)

                Button("Log Out") {
                    authViewModel.signOut()
                }
                .buttonStyle(.bordered)
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthViewModel())
}
