//
//  EpisodeDetailView.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 12/1/25.
//

import SwiftUI

struct EpisodeDetailView: View {
    let episode: RMEpisode
    @State private var note: String = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // Title + code
                VStack(alignment: .leading, spacing: 8) {
                    Text(episode.name)
                        .font(.title2.bold())

                    Text(episode.episode) // e.g. S01E01
                        .font(.headline)
                        .foregroundStyle(.secondary)

                    Text("Air date: \(episode.air_date)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Text("Characters in this episode: \(episode.characters.count)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                // Notes section
                VStack(alignment: .leading, spacing: 8) {
                    Text("My Notes")
                        .font(.headline)

                    TextEditor(text: $note)
                        .frame(minHeight: 140)
                        .padding(8)
                        .background(Color(.systemGray6))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }

                Button("Save Note") {
                    CharacterNotes.save(note, for: episode.id)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(16)
        }
        .navigationTitle("Episode Detail")
        .onAppear {
            note = CharacterNotes.load(for: episode.id)
        }
    }
}

#Preview {
    EpisodeDetailView(
        episode: RMEpisode(
            id: 1,
            name: "Pilot",
            air_date: "December 2, 2013",
            episode: "S01E01",
            characters: []
        )
    )
}
