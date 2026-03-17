//
//  Repository.swift
//  GitHubNetworking
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation

public struct Repository: Codable, Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let fullName: String
    public let description: String?
    public let htmlUrl: String
    public let stargazersCount: Int
    public let forksCount: Int
    public let createdAt: Date
    public let updatedAt: Date
    public let owner: Owner

    public init(
        id: Int,
        name: String,
        fullName: String,
        description: String?,
        htmlUrl: String,
        stargazersCount: Int,
        forksCount: Int,
        createdAt: Date,
        updatedAt: Date,
        owner: Owner
    ) {
        self.id = id
        self.name = name
        self.fullName = fullName
        self.description = description
        self.htmlUrl = htmlUrl
        self.stargazersCount = stargazersCount
        self.forksCount = forksCount
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.owner = owner
    }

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
