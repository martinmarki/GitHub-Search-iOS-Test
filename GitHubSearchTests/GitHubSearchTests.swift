//
//  GitHubSearchTests.swift
//  GitHubSearchTests
//
//  Created by Martin on 2026. 03. 16..
//

import Testing
import Foundation
@testable import GitHubSearch
@testable import GitHubNetworking

@Suite("SearchViewModel Tests")
@MainActor
struct SearchViewModelTests {

    @Test("Successful search")
    func searchSuccess() async {
        let service = MockAPIService(result: .success(.sample))
        let viewModel = SearchViewModel(apiService: service)

        await viewModel.search(query: "swift")

        #expect(viewModel.repositories.count == 2)
        #expect(viewModel.repositories[0].fullName == "apple/swift")
        #expect(viewModel.repositories[1].fullName == "apple/swift-package-manager")
        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.lastSearchedQuery == "swift")
    }

    @Test("Search with empty query does nothing")
    func searchEmptyQuery() async {
        let service = MockAPIService(result: .success(.empty))
        let viewModel = SearchViewModel(apiService: service)

        await viewModel.search(query: "")

        #expect(viewModel.repositories.isEmpty)
        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.lastSearchedQuery == nil)
    }

    @Test("Failed search sets error message and clears repositories")
    func searchFailure() async {
        let service = MockAPIService(result: .failure(APIError.rateLimited))
        let viewModel = SearchViewModel(apiService: service)

        await viewModel.search(query: "swift")

        #expect(viewModel.repositories.isEmpty)
        #expect(viewModel.errorMessage != nil)
        #expect(viewModel.isLoading == false)
        #expect(viewModel.lastSearchedQuery == "swift")
    }

    @Test("Search clears previous error on new search")
    func searchClearsPreviousError() async {
        let response = SearchResponse(totalCount: 1, incompleteResults: false, items: [.sample])
        let service = MockAPIService(result: .success(response))
        let viewModel = SearchViewModel(apiService: service)
        viewModel.errorMessage = "Previous error"

        await viewModel.search(query: "swift")

        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.repositories.count == 1)
    }

    @Test("Network error provides a message")
    func networkError() async {
        let service = MockAPIService(result: .failure(APIError.noInternetConnection))
        let viewModel = SearchViewModel(apiService: service)

        await viewModel.search(query: "test")

            #expect(viewModel.errorMessage?.contains("internet") == true)
    }
}

// MARK: - Mock Data

private extension Owner {
    static let apple = Owner(
        login: "apple",
        avatarUrl: "https://avatars.githubusercontent.com/u/10639145",
        htmlUrl: "https://github.com/apple"
    )
}

private extension Repository {
    static let sample = Repository(
        id: 44838949,
        name: "swift",
        fullName: "apple/swift",
        description: "The Swift Programming Language",
        htmlUrl: "https://github.com/apple/swift",
        stargazersCount: 67000,
        forksCount: 10500,
        createdAt: Date(timeIntervalSince1970: 1369785600),
        updatedAt: Date(timeIntervalSince1970: 1741824000),
        owner: .apple
    )

    static let sample2 = Repository(
        id: 45990023,
        name: "swift-package-manager",
        fullName: "apple/swift-package-manager",
        description: "The Package Manager for the Swift Programming Language",
        htmlUrl: "https://github.com/apple/swift-package-manager",
        stargazersCount: 9500,
        forksCount: 1300,
        createdAt: Date(timeIntervalSince1970: 1422057600),
        updatedAt: Date(timeIntervalSince1970: 1741824000),
        owner: .apple
    )
}

private extension SearchResponse {
    static let sample = SearchResponse(
        totalCount: 2,
        incompleteResults: false,
        items: [.sample, .sample2]
    )

    static let empty = SearchResponse(
        totalCount: 0,
        incompleteResults: false,
        items: []
    )
}
