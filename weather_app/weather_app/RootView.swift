//
//  RootView.swift
//  weather_app
//
//  Created by Dave Mandi on 4/12/26.
//


import SwiftUI

struct RootView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    var body: some View {
        Group {
            if authViewModel.user != nil {
                HomeView()
            } else {
                AuthView()
            }
        }
    }
}