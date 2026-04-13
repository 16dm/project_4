//
//  CityListView.swift
//  weather_app
//
//  Created by Dave Mandi on 4/12/26.
//

import SwiftUI

struct City: Identifiable {
    let id = UUID()
    let name: String
    let latitude: Double
    let longitude: Double
}

struct CityListView: View {
    let cities = [
        City(name: "Los Angeles", latitude: 34.0522, longitude: -118.2437),
        City(name: "Santa Monica", latitude: 34.0195, longitude: -118.4912),
        City(name: "Pasadena", latitude: 34.1478, longitude: -118.1445),
        City(name: "Long Beach", latitude: 33.7701, longitude: -118.1937),
        City(name: "Glendale", latitude: 34.1425, longitude: -118.2551),
        City(name: "Burbank", latitude: 34.1808, longitude: -118.3090)
    ]

    var body: some View {
        List(cities) { city in
            NavigationLink(destination: WeatherDetailView(city: city)) {
                Text(city.name)
            }
        }
        .navigationTitle("LA County Weather")
    }
}

#Preview {
    CityListView()
}
