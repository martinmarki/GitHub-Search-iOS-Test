//
//  Repository.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation

struct Repository: Codable, Identifiable, Hashable {
    let id: Int
    let name: String
    let fullName: String
    let description: String?
    let htmlUrl: String
    let stargazersCount: Int
    let forksCount: Int
    let createdAt: Date
    let updatedAt: Date
    let owner: Owner

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case fullName = "full_name"
        case description
        case htmlUrl = "html_url"
        case stargazersCount = "stargazers_count"
        case forksCount = "forks_count"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case owner
    }
}

extension Repository {
    static let mocks: [Repository] = [
        Repository(
            id: 1,
            name: "swift",
            fullName: "apple/swift",
            description: "The Swift Programming Language",
            htmlUrl: "https://github.com/apple/swift",
            stargazersCount: 67000,
            forksCount: 10500,
            createdAt: Date(timeIntervalSince1970: 1369785600),
            updatedAt: Date(),
            owner: .mock
        ),
        Repository(
            id: 2,
            name: "swift-package-manager",
            fullName: "apple/swift-package-manager",
            description: "The Package Manager for the Swift Programming Language",
            htmlUrl: "https://github.com/apple/swift-package-manager",
            stargazersCount: 9500,
            forksCount: 1300,
            createdAt: Date(timeIntervalSince1970: 1422057600),
            updatedAt: Date(),
            owner: .mock
        )
    ]
}
