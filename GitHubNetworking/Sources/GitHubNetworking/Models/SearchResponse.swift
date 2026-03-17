//
//  SearchResponse.swift
//  GitHubNetworking
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation

public struct SearchResponse: Codable {
    public let totalCount: Int
    public let incompleteResults: Bool
    public let items: [Repository]

    enum CodingKeys: String, CodingKey {
        case totalCount = "total_count"
        case incompleteResults = "incomplete_results"
        case items
    }
}
