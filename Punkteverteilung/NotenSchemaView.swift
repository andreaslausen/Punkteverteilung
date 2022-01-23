//
//  NotenSchemaView.swift
//  Punkteverteilung
//
//  Created by Andreas Lausen on 10.01.22.
//

import SwiftUI

struct NotenSchemaView: View {
    
    var noten : [Note]
    
    var body: some View {
            VStack {
                Text("Notenschema").font(.title).multilineTextAlignment(.leading).padding(.bottom)
                ForEach(noten) { note in
                    HStack {
                        Text(String(note.prozentObergrenze)).frame(width: 50, alignment: .trailing)
                        Text("-")
                        Text(String(note.prozentUntergrenze)).frame(width: 50, alignment: .leading)
                        Text("%")
                        Text(String(note.bezeichnung))
                    }.font(.system(.body, design: .monospaced))
                    
                }
            }
            .padding(20)
            .background(Color(hex: 0x81B29A))
            .cornerRadius(20)
            .shadow(radius: 5)
        }
    }

struct NotenSchemaView_Previews: PreviewProvider {
    static var previews: some View {
        NotenSchemaView(noten: noten)
    }
}

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 08) & 0xff) / 255,
            blue: Double((hex >> 00) & 0xff) / 255,
            opacity: alpha
        )
    }
}
