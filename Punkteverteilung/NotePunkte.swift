//
//  NoteErgebnis.swift
//  Punkteverteilung
//
//  Created by Andreas Lausen on 09.01.22.
//

import Foundation


struct NotePunkte {
    var punkteObergrenze : Double
    var punkteUntergrenze : Double
    var bezeichnung : String
    var text : String {
//        return "\("\(round(punkteObergrenze * 100) / 100)\tP".padding5)\t-\t\("\(round(punkteUntergrenze) / 100)\tP".padding5)\t\(bezeichnung)"
        return "\("\(String(format: "%.1f", punkteObergrenze))".padding5)\t-\t\("\(String(format: "%.1f", punkteUntergrenze))".padding5)\tP\t\(bezeichnung)"
    }
}

extension String {
    var padding5: String {return self.padding(toLength:5, withPad: " ", startingAt: 0)}

}
