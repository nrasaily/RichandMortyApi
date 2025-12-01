//
//  LocationDetailView.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 12/1/25.
//

import SwiftUI
import Combine

struct LocationDetailView: View {
    let location: RMLocation

    var body: some View {
        List {
            Section(header: Text("Name")) {
                Text(location.name)
            }

            Section(header: Text("Type")) {
                Text(location.type)
            }

            Section(header: Text("Dimension")) {
                Text(location.dimension)
            }

            Section(header: Text("Residents")) {
                ForEach(location.residents, id: \.self) { url in
                    Text(url)
                        .font(.caption)
                }
            }
        }
        .navigationTitle(location.name)
    }
}
extension RMLocation {
    static let sample = RMLocation(
        id: 1,
        name: "Earth (C-137)",
        type: "Planet",
        dimension: "Dimension C-137",
        residents: [
            "https://rickandmortyapi.com/api/character/1",
            "https://rickandmortyapi.com/api/character/2"
        ]
    )
}


#Preview {
    LocationDetailView(location: .sample)
}
