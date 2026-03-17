//
//  DetailView.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 17..
//

import SwiftUI

struct DetailView: View {
    let repository: Repository

    var body: some View {
        List {
            Section("Owner") {
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: repository.owner.avatarUrl)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .foregroundStyle(.secondary)
                    }
                    .frame(width: 48, height: 48)
                    .clipShape(Circle())

                    Text(repository.owner.login)
                        .font(.headline)

                    Spacer()

                    Link(destination: URL(string: repository.owner.htmlUrl)!) {
                        Image(systemName: "arrow.up.right.square")
                            .foregroundStyle(.gray)
                    }
                }
            }

            Section("Details") {
                LabeledContent("Full name", value: repository.fullName)
                if let description = repository.description {
                    LabeledContent("Description", value: description)
                }
                Link(repository.htmlUrl, destination: URL(string: repository.htmlUrl)!)
            }

            Section("Stats") {
                LabeledContent("Stars", value: repository.stargazersCount.formatted())
                LabeledContent("Forks", value: repository.forksCount.formatted())
            }

            Section("Dates") {
                LabeledContent("Created", value: repository.createdAt.formatted(date: .abbreviated, time: .omitted))
                LabeledContent("Updated", value: repository.updatedAt.formatted(date: .abbreviated, time: .omitted))
            }
        }
        .navigationTitle(repository.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    DetailView(repository: Repository.mocks[0])
}
