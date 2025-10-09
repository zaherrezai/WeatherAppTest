//
//  ContentView.swift
//  WeatherAppTest
//
//  Created by user285702 on 07.10.25.
//

import SwiftUI
struct ContentView: View {
    @State private var isNight = false
    var body: some View {
        ZStack{
            backgroundView(isNight: isNight)
            VStack{
                cityName(nameOfCity: "Cupertino, CA")
                mainWeatherStatusView(imageName:isNight ? "cloud.moon.fill" : "cloud.sun.fill", temperatur: 56)
                HStack{
                    WeatherDayView(dayOfWeek: "MON", imageName: "cloud.sun.fill", temperature: 56)
                    WeatherDayView(dayOfWeek: "DIN", imageName: "cloud.sun.fill", temperature: 54)
                    WeatherDayView(dayOfWeek: "MIT", imageName: "cloud.drizzle.fill", temperature: 87)
                    WeatherDayView(dayOfWeek: "DON", imageName: "cloud.bolt.fill", temperature: 24)
                    WeatherDayView(dayOfWeek: "FRE", imageName: "cloud.snow.fill", temperature: 21)
                }
                Spacer()
                Button{
                    isNight.toggle()
                } label: {
                    WeatherButton(title: "Change Day time", textColor: .blue, backgroundColor: .white)
                }
                Spacer()
            }
        }
    }
}

#Preview {
    ContentView()
}
                            struct WeatherDayView: View {
    var dayOfWeek: String
    var imageName: String
    var temperature: Int
    var body: some View {
        VStack(alignment: .leading){
            Text(dayOfWeek)
                .font(.system(size: 15))
                .foregroundColor(.white)
                
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50,height: 50)
            Text("\(temperature)º")
                .font(.system(size: 20))
                .foregroundColor(.white)
        }    }
}
struct backgroundView: View     {
                            var isNight : Bool
    var body: some View {
        LinearGradient(colors: [isNight ? .black : .blue, isNight ? .gray : Color("lightblue")],
                       startPoint: .topLeading,
                       endPoint: .bottomTrailing)
        .ignoresSafeArea(.all)
    }
}
struct cityName:View {
    var nameOfCity: String
    var body: some View {
        Text(nameOfCity)
            .font(.system(size: 32,
                          weight: .medium,
                          design: .default))
            .foregroundColor(.white)
    }
}
struct mainWeatherStatusView: View {
    var imageName: String
    var temperatur: Int
    var body: some View {
        VStack(spacing: 2){
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180,height: 180,alignment: .center)
            Text("\(temperatur)º")
                .foregroundColor(.white)
                .font(.system(size: 50,weight: .medium, design: .default))
        }
        .padding(.bottom,50)
    }
}

