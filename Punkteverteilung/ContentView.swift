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
    @State private var showingImpressumView = false
    
    var body: some View {
        
        NavigationView {
            ZStack {
                Colors.background.edgesIgnoringSafeArea(.all)
                VStack {
                    NotenSchemaView(noten: noten)
                        .padding()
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
                .toolbar {
                    ToolbarItemGroup(placement: .navigationBarTrailing) {
                        Button(action: {
                            showingImpressumView.toggle()
                        }) {
                            // TODO: Das muss ein anderes Icon sein
                            Image(systemName: "info.circle").imageScale(.large).tint(Colors.tint)
                        }
                        .sheet(isPresented: $showingImpressumView) {
                            NavigationView {
                                ImpressumView()
                                    .navigationBarTitle("Impressum")
                                    .toolbar {
                                        ToolbarItemGroup(placement: .navigationBarTrailing) {
                                            Button("Fertig", action: {
                                                showingImpressumView = false
                                            }).tint(Colors.tint)
                                        }
                                    }
                            }
                        }
                    }
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .previewInterfaceOrientation(.portrait)
    }
}
