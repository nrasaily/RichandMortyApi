//
//  CharacterDetailView.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 11/26/25.
//

import SwiftUI

struct CharacterDetailView: View {
    let character: RMCharacter
    @State private var note: String = ""
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                AsyncImage(url: URL(string: character.image)!) { img in
                    img.resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.5) }
                .frame(height: 260)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(character.name)
                        .font(.title2.bold())
                    
                    Text("Species: \(character.species) - Status: \(character.status)")
                        .foregroundStyle(.secondary)
                }
                VStack(alignment: .leading, spacing: 8) {
                    Text("My Notes").font(.headline)
                    TextEditor(text: $note)
                        .frame(minHeight: 140)
                        .padding(8)
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    
                }
                Button("Save Note") {
                    CharacterNotes.save(note, for: character.id)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(16)
        }
        .navigationTitle("Detail")
        .onAppear {
            note = CharacterNotes.load(for: character.id)
        }
                    
                   
    }
}
