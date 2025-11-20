//
//  ContentView.swift
//  reservations
//
//  Created by Sujith S on 30/11/23.
//

import SwiftUI

struct ContentView: View {
    @State var personcount: Int = 1
    var body: some View {
        VStack {
            Text("Little Lemon")
            Text(/*@START_MENU_TOKEN@*/"Reservation"/*@END_MENU_TOKEN@*/)
            Stepper {
               Text("Reservation for: \(personcount)")
            } onIncrement: {
            personcount += 1
            } onDecrement: {
                personcount = (personcount == 1) ? 1 : personcount - 1
            }
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView(personcount: 10)
}
