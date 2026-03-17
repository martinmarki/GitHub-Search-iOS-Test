//
//  Owner.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 17..
//

import Foundation

struct Owner: Codable, Hashable {
    let login: String
    let avatarUrl: String
    let htmlUrl: String

    enum CodingKeys: String, CodingKey {
        case login
        case avatarUrl = "avatar_url"
        case htmlUrl = "html_url"
    }
}

extension Owner {
    static let mock = Owner(
        login: "apple",
        avatarUrl: "https://avatars.githubusercontent.com/u/10639145",
        htmlUrl: "https://github.com/apple"
    )
}
