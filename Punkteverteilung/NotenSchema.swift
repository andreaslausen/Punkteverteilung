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
        
        for note in self.noten {
            punkteText.append(note.berechnePunkte(gesamtPunktzahl: gesamtPunktzahl).text)
            punkteText.append("\n")
        }
        return punkteText
    }
}
