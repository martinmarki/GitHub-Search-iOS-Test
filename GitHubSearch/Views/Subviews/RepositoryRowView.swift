//
//  RepositoryRowView.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 17..
//

import SwiftUI
import GitHubNetworking

struct RepositoryRowView: View {
    let repository: Repository

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(repository.fullName)
                .font(.headline)
            if let description = repository.description {
                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            HStack(spacing: 12) {
                HStack(spacing: 3) {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                    Text(repository.stargazersCount.formatted())
                }
                HStack(spacing: 3) {
                    Image(systemName: "clock.fill")
                    Text(repository.updatedAt.formatted(date: .abbreviated, time: .omitted))
                }
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
    }
}
