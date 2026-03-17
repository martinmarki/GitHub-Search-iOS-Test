//
//  OwnerView.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 17..
//

import SwiftUI
import GitHubNetworking

struct OwnerView: View {
    let owner: Owner

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: owner.avatarUrl)) { image in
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

            Text(owner.login)
                .font(.headline)

            Spacer()

            Link(destination: URL(string: owner.htmlUrl)!) {
                Image(systemName: "arrow.up.right.square")
                    .foregroundStyle(.gray)
            }
        }
    }
}
