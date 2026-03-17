//
//  APIError.swift
//  GitHubNetworking
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation

public enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case noInternetConnection
    case timeout
    case rateLimited
    case networkError(URLError)
    case decodingFailed(Error)

    public var errorDescription: String? {
        switch self {
        case .invalidURL: "Failed to construct a valid request URL."
        case .invalidResponse: "The server returned an invalid response."
        case .noInternetConnection: "No internet connection. Please check your network settings."
        case .timeout: "The request timed out. Please try again."
        case .rateLimited: "GitHub API rate limit exceeded. Please wait before searching again."
        case .networkError(let error): "A network error occurred: \(error.localizedDescription)"
        case .decodingFailed(let error): "Failed to decode the response: \(error.localizedDescription)"
        }
    }
}
