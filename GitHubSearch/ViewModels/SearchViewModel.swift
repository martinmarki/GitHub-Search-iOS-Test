//
//  SearchViewModel.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation
import GitHubNetworking

@Observable
final class SearchViewModel {
    private let apiService: APIServiceProtocol

    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    var repositories: [Repository] = []
    var errorMessage: String?
    var isLoading = false
    private(set) var lastSearchedQuery: String?

    func search(query: String) async {
        guard !query.isEmpty else { return }

        isLoading = true
        defer { isLoading = false }
        errorMessage = nil
        lastSearchedQuery = query

        do {
            let response = try await apiService.searchRepositories(query: query)
            repositories = response.items
        } catch {
            errorMessage = error.localizedDescription
            repositories = []
        }
    }
}
