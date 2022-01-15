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
        return "\("\(punkteObergrenze) P".padding5)\t-\t\("\(punkteUntergrenze) P".padding5)\t\(bezeichnung)"
    }
}

extension String {
    var padding5 : String {return self.padding(toLength: 5, withPad: " ", startingAt: 0)}

}
