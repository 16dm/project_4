//
//  WeatherViewModel.swift
//  weather_app
//
//  Created by Dave Mandi on 4/5/26.
//


import SwiftUI
import Combine
import Foundation

@MainActor
final class WeatherViewModel: ObservableObject {
    @Published var temperature: String = ""
    @Published var windSpeed: String = ""
    @Published var isDay: String = ""
    @Published var maxTemp: String = ""
    @Published var minTemp: String = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = WeatherService()

    func fetchWeather(latitude: Double, longitude: Double) async {
        isLoading = true
        errorMessage = nil

        do {
            let response = try await service.fetchWeather(latitude: latitude, longitude: longitude)

            temperature = "\(response.current.temperature2m)°F"
            windSpeed = "\(response.current.windSpeed10m) mph"
            isDay = response.current.isDay == 1 ? "Yes" : "No"

            if let max = response.daily.temperature2mMax.first {
                maxTemp = "\(max)°F"
            }

            if let min = response.daily.temperature2mMin.first {
                minTemp = "\(min)°F"
            }
        } catch {
            errorMessage = "Failed to load weather: \(error.localizedDescription)"
        }

        isLoading = false
    }
}
