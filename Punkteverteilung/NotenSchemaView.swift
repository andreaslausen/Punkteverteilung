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
                    .foregroundColor(Colors.background)
                ForEach(noten) { note in
                    HStack {
                        Text(String(note.prozentObergrenze)).frame(width: 50, alignment: .trailing)
                        Text("-")
                        Text(String(note.prozentUntergrenze)).frame(width: 50, alignment: .leading)
                        Text("%")
                        Text(String(note.bezeichnung))
                    }.font(.system(.body, design: .monospaced)).foregroundColor(Colors.background)
                    
                }
            }
            .padding(20)
            .background(Colors.notenSchema)
            .cornerRadius(20)
            .shadow(radius: 5)
        }
    }

struct NotenSchemaView_Previews: PreviewProvider {
    static var previews: some View {
        NotenSchemaView(noten: noten)
    }
}
