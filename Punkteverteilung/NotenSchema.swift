//
//  NotenSchema.swift
//  Punkteverteilung
//
//  Created by Andreas Lausen on 10.01.22.
//

import Foundation

// TODO: Funktion zur Validierung
struct NotenSchema {
    let noten : [Note]
    let gesamtPunktzahl : Int
    
    func berechnen() -> String {
        var punkteText = ""
        
        for (index, note) in self.noten.enumerated() {
            punkteText.append(note.berechnePunkte(gesamtPunktzahl: gesamtPunktzahl).text)
            if index < self.noten.endIndex-1 {
                punkteText.append("\n")
            }
        }
        
        return punkteText
    }
}
