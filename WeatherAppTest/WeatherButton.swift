//
//  WeatherButton.swift
//  WeatherAppTest
//
//  Created by user285702 on 08.10.25.
//
import SwiftUI
struct WeatherButton:View {
    var title: String
    var textColor: Color
    var backgroundColor: Color
    var body: some View {
        Text(title)
            .font(.system(size: 20))
            .foregroundColor(textColor)
            .frame(width: 280, height: 50)                                          
            .background(backgroundColor)
            .cornerRadius(10)
    }
}

#Preview {
    WeatherButton(title: "test", textColor: .white, backgroundColor: .blue)
}
