//
//  SwiftUIView.swift
//  Punkteverteilung
//
//  Created by Andreas Lausen on 24.01.22.
//

import SwiftUI

struct ImpressumView: View {
    var body: some View {
        VStack {
            Text("""
    Angaben gemäß § 5 TMG
    
    Andreas Lausen
    Auf der Sandhude 10
    31141 Hildesheim
    
    Telefon: 0151 42853750
    E-Mail: apps@andreaslausen.com
    
    Umsatzsteuer-Identifikationsnummer (USt-IdNr.): DE344359429
    """)
                .tint(Colors.tint)
                .padding()
            Spacer()
        }
    }
}

struct SwiftUIView_Previews: PreviewProvider {
    static var previews: some View {
        ImpressumView()
    }
}
