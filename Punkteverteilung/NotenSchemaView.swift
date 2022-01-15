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
            
            ForEach(noten) { note in
                HStack {
                    Text(String(note.prozentObergrenze).padding5)
                    Text(" - ")
                    Text(String(note.prozentUntergrenze).padding5)
                    Text("%")
                    Text(String(note.bezeichnung))
                }
            }
        }
    }
}

struct NotenSchemaView_Previews: PreviewProvider {
    static var previews: some View {
        NotenSchemaView(noten: noten)
    }
}
