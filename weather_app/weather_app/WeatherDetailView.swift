//
//  WeatherDetailView.swift
//  weather_app
//
//  Created by Dave Mandi on 4/5/26.
//

import SwiftUI
import Combine

struct WeatherDetailView: View {
    let city: City
    @StateObject private var viewModel = WeatherViewModel()

    var body: some View {
        VStack(spacing: 16) {
            if viewModel.isLoading {
                ProgressView("Loading weather...")
            } else if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding()
            } else {
                Text(city.name)
                    .font(.largeTitle)
                    .bold()

                Text(viewModel.temperature)
                    .font(.title)

                Text("Wind Speed: \(viewModel.windSpeed)")
                Text("Daytime: \(viewModel.isDay)")
                Text("High Today: \(viewModel.maxTemp)")
                Text("Low Today: \(viewModel.minTemp)")
            }

            Spacer()
        }
        .padding()
        .navigationTitle("") // clear nav title
        .navigationBarTitleDisplayMode(.inline) // optional: avoid extra space
        .task {
            await viewModel.fetchWeather(latitude: city.latitude, longitude: city.longitude)
        }
    }
}
