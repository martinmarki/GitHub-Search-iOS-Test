//
//  APIService.swift
//  GitHubNetworking
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation

public protocol APIServiceProtocol {
    func searchRepositories(query: String) async throws -> SearchResponse
}

public struct APIService: APIServiceProtocol {
    private let baseURL = URL(string: "https://api.github.com")
    private let decoder: JSONDecoder = {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }()

    public init() {}

    public func searchRepositories(query: String) async throws -> SearchResponse {
        let request = try makeRequest(path: "/search/repositories", queryItems: [
            URLQueryItem(name: "q", value: query),
            URLQueryItem(name: "page", value: "1"),
            URLQueryItem(name: "per_page", value: "30")
        ])

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(for: request)
        } catch let urlError as URLError {
            switch urlError.code {
            case .notConnectedToInternet, .networkConnectionLost: throw APIError.noInternetConnection
            case .timedOut: throw APIError.timeout
            default: throw APIError.networkError(urlError)
            }
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.invalidResponse
        }

        switch httpResponse.statusCode {
        case 200: break
        case 403, 429: throw APIError.rateLimited
        default: throw APIError.invalidResponse
        }

        do {
            return try decoder.decode(SearchResponse.self, from: data)
        } catch {
            throw APIError.decodingFailed(error)
        }
    }

    private func makeRequest(path: String, queryItems: [URLQueryItem]) throws -> URLRequest {
        guard let base = baseURL else { throw APIError.invalidURL }

        var components = URLComponents(url: base.appending(path: path), resolvingAgainstBaseURL: false)
        components?.queryItems = queryItems

        guard let url = components?.url else { throw APIError.invalidURL }

        var request = URLRequest(url: url)
        request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
        request.setValue("2022-11-28", forHTTPHeaderField: "X-GitHub-Api-Version")

        return request
    }
}
