//
//  Note.swift
//  Punkteverteilung
//
//  Created by Andreas Lausen on 09.01.22.
//

import Foundation
import SwiftUI

struct Note : Identifiable {
    var id: Int
    public var prozentObergrenze : Int
    var prozentUntergrenze : Int
    var bezeichnung : String
    
    func berechnePunkte(gesamtPunktzahl : Int) -> NotePunkte {
        let punkteObergrenze = Double(prozentObergrenze) * Double(gesamtPunktzahl) / 100;
        let punkteUntergrenze = Double(prozentUntergrenze) * Double(gesamtPunktzahl) / 100;
        
        return NotePunkte(punkteObergrenze: punkteObergrenze, punkteUntergrenze: punkteUntergrenze, bezeichnung: bezeichnung)
    }
}
