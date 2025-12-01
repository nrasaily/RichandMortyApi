//
//  LocationsVM.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 11/30/25.
//

import Foundation
import SwiftUI
import Combine

@MainActor
class LocationsVM: ObservableObject {

    @Published var state: LoadState = .idle
    @Published var locations: [RMLocation] = []
    @Published var info: Info?
    @Published var searchText: String = ""

    private var page = 1
    private let api = APIClient()

    // First load
    func firstLoad() async {
        page = 1
        await load()
    }

    // Apply search
    func applySearch() async {
        page = 1
        await load()
    }

    func load() async {
        state = .loading

        do {
            let response = try await api.fetchLocation(
                page: page,
                name: searchText.isEmpty ? nil : searchText
            )

            locations = response.results
            info = response.info
            state = .loaded

        } catch {
            state = .failed("Failed to load locations")
        }
    }

    // Next page
    func nextPage() async {
        guard info?.next != nil else { return }
        page += 1
        await load()
    }

    // Previous page
    func prevPage() async {
        guard info?.prev != nil, page > 1 else { return }
        page -= 1
        await load()
    }
}
