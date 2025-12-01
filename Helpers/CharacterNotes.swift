//
//  CharacterNotes.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 11/26/25.
//
import Foundation

enum CharacterNotes {
    static func key(_ id: Int) -> String { "rm_note_\(id)"}
    static func load(for id: Int) -> String {
        UserDefaults.standard.string(forKey: key(id)) ?? ""
    }
    static func save(_ text: String, for id: Int) {
        UserDefaults.standard.set(text, forKey: key(id))
    }
}
