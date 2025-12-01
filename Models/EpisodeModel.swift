//
//  EpisodeModel.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 11/29/25.
//

import Foundation

public struct EpisodeResponse: Codable, Hashable {
    public let info: Info
    public let results: [RMEpisode]
}


public struct RMEpisode: Codable, Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let air_date: String
    public let episode: String
    public let characters: [String] // episode URLs
}
