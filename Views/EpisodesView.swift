//
//  EpisodesView.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 12/1/25.
//

import SwiftUI

struct EpisodesView: View {
    @StateObject var vm = EpisodesVM()

    var body: some View {
        NavigationStack {
            Group { content }
                .navigationTitle("Episodes")
                .navigationDestination(for: RMEpisode.self) { ep in
                    EpisodeDetailView(episode: ep)
                }
                .searchable(text: $vm.searchText, prompt: "Search episodes")
                .onSubmit(of: .search) {
                    Task { await vm.applySearch() }
                }
                .toolbar {
                    ToolbarItemGroup(placement: .navigationBarTrailing) {

                        Button("Prev") {
                            Task { await vm.prevPage() }
                        }
                        .disabled(!(vm.info?.prev != nil))

                        Button("Next") {
                            Task { await vm.nextPage() }
                        }
                        .disabled(!(vm.info?.next != nil))
                    }
                }
                .task { await vm.firstLoad() }
                .refreshable { await vm.applySearch() }
        }
    }
}

extension EpisodesView {
    @ViewBuilder
    var content: some View {
        switch vm.state {
        case .idle, .loading:
            ProgressView("Loading episodes...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)

        case .failed(let message):
            VStack(spacing: 12) {
                Text("Failed to load episodes")
                    .font(.headline)

                Text(message)
                    .foregroundColor(.secondary)
            }

        case .loaded:
            List(vm.episodes) { ep in
                NavigationLink(value: ep) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(ep.episode) // S01E01
                            .font(.headline)

                        Text(ep.name)
                            .font(.subheadline)

                        Text("Air date: \(ep.air_date)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
            .listStyle(.insetGrouped)
        }
    }
}
#Preview {
    
}