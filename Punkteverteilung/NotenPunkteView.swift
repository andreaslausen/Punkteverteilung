//
//  NotenPunkteView.swift
//  Punkteverteilung
//
//  Created by Andreas Lausen on 10.01.22.
//

import SwiftUI

struct NotenPunkteView: View {
    
    @Binding var notenSchema: NotenSchema
    
    var body: some View {
        
            VStack {
                Text("Punkte").font(.title).multilineTextAlignment(.leading).padding(.bottom)
                Text(notenSchema.berechnen()).font(.system(.body, design: .monospaced))
                    
            }
            .padding(20)
            .background(Color(hex: 0xF2CC8F))
            .cornerRadius(20)
            .shadow(radius: 5)
        
    }
}

struct NotenPunkteView_Previews: PreviewProvider {
    static var previews: some View {
        NotenPunkteView(notenSchema: .constant(NotenSchema(noten: noten, gesamtPunktzahl: 20)))
    }
}
