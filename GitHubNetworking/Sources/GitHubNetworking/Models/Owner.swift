//
//  Owner.swift
//  GitHubNetworking
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation

public struct Owner: Codable, Hashable {
    public let login: String
    public let avatarUrl: String
    public let htmlUrl: String

    enum CodingKeys: String, CodingKey {
        case login
        case avatarUrl = "avatar_url"
        case htmlUrl = "html_url"
    }
}
