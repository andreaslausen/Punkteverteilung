//
//  ContentView.swift
//  Punkteverteilung
//
//  Created by Andreas Lausen on 26.12.21.
//

import SwiftUI

struct ContentView: View {
    
    @State private var notenschema = NotenSchema(noten: noten, gesamtPunktzahl: 20)
    
    @State private var gesamtpunktzahl = 20
    
    //    let formatter: NumberFormatter = {
    //        let formatter = NumberFormatter()
    //        formatter.numberStyle = .none
    //        return formatter
    //    }()
    
    var body: some View {
        
        NavigationView {
            ZStack {
                Color(hex: 0xF4F1DE).edgesIgnoringSafeArea(.all)
                VStack {
                    NotenSchemaView(noten: noten)
                        .padding()
                    //            HStack {
                    //                Text("Gesamtpunktzahl")
                    //                TextField("Gesamtpunktzahl", value: $gesamtpunktzahl, formatter: formatter)
                    //                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    //                    .keyboardType(.numberPad)
                    //
                    //                    .onChange(of: gesamtpunktzahl) {
                    //                        notenschema = NotenSchema(noten: noten, gesamtPunktzahl: $0)
                    //                    }
                    //            }.padding()
                        Stepper("Gesamtpunktzahl: \(gesamtpunktzahl)", value: $gesamtpunktzahl) {_ in
                            if (gesamtpunktzahl < 1) {
                                gesamtpunktzahl = 1
                            }
                            notenschema = NotenSchema(noten: noten, gesamtPunktzahl: gesamtpunktzahl)
                        }.frame(width: 300)
                        .padding()
                    
                        
                    NotenPunkteView(notenSchema: $notenschema)
                    
                }
                
                .navigationBarTitle("Punkteverteilung")
                 .navigationBarTitleDisplayMode(.inline)
                .foregroundColor(Color(hex: 0x3D405B))
                
            }
            
            
        }
        .navigationViewStyle(StackNavigationViewStyle())
        
        
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
