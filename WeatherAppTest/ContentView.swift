//
//  ContentView.swift
//  WeatherAppTest
//
//  Created by user285702 on 07.10.25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            backgroundView(backGroundColorTop: .blue, backgroundColorButtomn: Color("lightblue"))
            VStack{
                cityName(nameOfCity: "Cupertino, CA")
                mainWeatherStatusView(imageName: "cloud.sun.fill", temperatur: 56)
                HStack{
                    WeatherDayView(dayOfWeek: "MON", imageName: "cloud.sun.fill", temperature: 56)
                    WeatherDayView(dayOfWeek: "DIN", imageName: "cloud.sun.fill", temperature: 54)
                    WeatherDayView(dayOfWeek: "MIT", imageName: "cloud.drizzle.fill", temperature: 87)
                    WeatherDayView(dayOfWeek: "DON", imageName: "cloud.bolt.fill", temperature: 24)
                    WeatherDayView(dayOfWeek: "FRE", imageName: "cloud.snow.fill", temperature: 21)
                }
                Spacer()
                Button{
                    print("taped")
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
struct backgroundView: View {
    var backGroundColorTop: Color
    var backgroundColorButtomn: Color
    var body: some View {
        LinearGradient(colors: [backGroundColorTop, backgroundColorButtomn],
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

