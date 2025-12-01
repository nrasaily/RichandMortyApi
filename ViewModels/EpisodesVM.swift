//
//  EpisodesVM.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 11/30/25.
//
import Foundation
import Combine

enum LoadState: Equatable {
    case idle
    case loading
    case loaded
    case failed(String)
}


class EpisodesVM: ObservableObject {

    @Published var state: LoadState = .idle
    @Published var episodes: [RMEpisode] = []
    @Published var info: Info?
    @Published var searchText: String = ""

    private var page = 1
    private let api = APIClient()

    func firstLoad() async {
        page = 1
        await load()
    }

    func applySearch() async {
        page = 1
        await load()
    }

    func load() async {
        state = .loading
        do {
            let response = try await api.fetchEpisode(
                page: page,
                name: searchText.isEmpty ? nil : searchText
            )
            episodes = response.results
            info = response.info
            state = .loaded
        } catch {
            state = .failed("Failed to load episodes")
        }
    }

    func nextPage() async {
        guard info?.next != nil else { return }
        page += 1
        await load()
    }

    func prevPage() async {
        guard info?.prev != nil, page > 1 else { return }
        page -= 1
        await load()
    }
}
