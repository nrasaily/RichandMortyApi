//
//  HomeView.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 12/1/25.
//

import SwiftUI

enum TabType: String, CaseIterable {
    case characters = "Characters"
    case locations = "Locations"
    case episodes = "Episodes"
}

struct HomeView: View {
    @State private var tab: TabType = .characters

    var body: some View {
        VStack {
            Picker("Tab", selection: $tab) {
                ForEach(TabType.allCases, id: \.self) { t in
                    Text(t.rawValue).tag(t)
                }
            }
            .pickerStyle(.segmented)
            .padding()

            // Switch between views
            switch tab {
            case .characters:
                CharactersView()
            case .locations:
                LocationsView()
            case .episodes:
                EpisodesView()
            }
        }
    }
}
#Preview {
    
}