//
//  MockAPIService.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation
import GitHubNetworking

struct MockAPIService: APIServiceProtocol {
    var result: Result<SearchResponse, Error>

    func searchRepositories(query: String) async throws -> SearchResponse {
        try result.get()
    }
}
