//
//  LocationsView.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 11/30/25.
//

import SwiftUI
import Combine

struct LocationsView: View {

    @StateObject var vm = LocationsVM()

    var body: some View {
        NavigationStack {
            Group {
                content
            }
            .navigationTitle("List Of Locations")
            .navigationDestination(for: RMLocation.self) { location in
                LocationDetailView(location: location)
            }
            .searchable(text: $vm.searchText, prompt: "Search Locations")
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
            .task {
                await vm.firstLoad()
            }
            .refreshable {
                await vm.applySearch()
            }
        }
    }
}

// MARK: - CONTENT VIEW
extension LocationsView {
    @ViewBuilder
    var content: some View {
        switch vm.state {
        case .idle, .loading:
            ProgressView("Loading locations...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)

        case .failed(let message):
            VStack(spacing: 12) {
                Text("Failed to load locations")
                    .font(.headline)
                Text(message)
                    .foregroundColor(.secondary)

                Button("Try Again") {
                    Task { await vm.firstLoad() }
                }
                .buttonStyle(.borderedProminent)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

        case .loaded:
            List(vm.locations) { location in
                NavigationLink(value: location) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(location.name)
                            .font(.headline)
                        Text("Type: \(location.type) • \(location.dimension)")
                            .foregroundColor(.secondary)
                        Text("Residents: \(location.residents.count)")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
            .listStyle(.insetGrouped)
        }
    }
}

