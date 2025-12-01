//
//  Location.swift
//  RickandMorty
//
//  Created by Nar Rasaily on 11/29/25.
//

import Foundation

public struct LocationResponse: Codable, Hashable {
    public let info: Info
    public let results: [RMLocation]
}


public struct RMLocation: Codable, Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let type: String
    public let dimension: String
    public let residents: [String] // episode URLs
}
