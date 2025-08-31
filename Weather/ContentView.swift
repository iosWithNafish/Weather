//
//  ContentView.swift
//  Weather
//
//  Created by Nafish on 30/08/25.
//


import SwiftUI
//import Alamofire

struct WeatherResponse: Decodable {
    let current: CurrentWeather
}

struct CurrentWeather: Decodable {
    let temp_c: Double
    let condition: Condition
}


struct Condition: Decodable {
    let text: String
}

struct ContentView: View {
    @State private var weather: CurrentWeather? = nil
    
    var body: some View {
        VStack {
            if let weather = weather {
                
                Text("Today: \(weather.temp_c, specifier: "%.1f")°C")
                    .font(.largeTitle)
                Text(weather.condition.text)
                    .font(.title)
            } else {
                Text("Loading weather...")
            }
        }
        .onAppear {
            fetchWeather()
        }
    }
    
    func fetchWeather() {
         let urlString = "https://api.weatherapi.com/v1/current.json?key=00ba582f7a2046fc93f143700253008&q=Bangalore"

        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let data = data {
                let decoder = JSONDecoder()
                if let weatherResponse = try? decoder.decode(WeatherResponse.self, from: data) {
                    DispatchQueue.main.async {
                        self.weather = weatherResponse.current
                    }
                }
            }
        }.resume()
    }
}

#Preview {
    ContentView()
}


