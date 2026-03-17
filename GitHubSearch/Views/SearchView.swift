//
//  SearchView.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 16..
//

import SwiftUI
import GitHubNetworking

struct SearchView: View {
    @Environment(\.colorScheme) private var colorScheme
    @State private var searchText = ""
    @State private var viewModel = SearchViewModel(apiService: APIService())

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                VStack(spacing: 12) {
                    HStack {
                        TextField("Search by name, owner, or topic", text: $searchText)
                            .textFieldStyle(.plain)
                            .submitLabel(.search)
                            .onSubmit { Task { await viewModel.search(query: searchText) } }
                        if !searchText.isEmpty {
                            Button {
                                searchText = ""
                                viewModel.repositories = []
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundStyle((colorScheme == .dark ? Color.white : Color.black).opacity(0.3))
                            }
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)

                    Button {
                        Task { await viewModel.search(query: searchText) }
                    } label: {
                        Label("Search", systemImage: "magnifyingglass")
                            .fontWeight(.semibold)
                    }
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .disabled(searchText.isEmpty)
                }

                if viewModel.isLoading {
                    Spacer()
                    ProgressView()
                    Spacer()
                } else if let errorMessage = viewModel.errorMessage {
                    ContentUnavailableView(
                        "Something went wrong",
                        systemImage: "exclamationmark.triangle",
                        description: Text(errorMessage)
                    )
                } else if viewModel.repositories.isEmpty, let query = viewModel.lastSearchedQuery {
                    ContentUnavailableView(
                        "No results for \"\(query)\"",
                        systemImage: "magnifyingglass",
                        description: Text("Try a different name, owner, or topic.")
                    )
                } else if !viewModel.repositories.isEmpty {
                    List(viewModel.repositories) { repo in
                        NavigationLink(value: repo) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(repo.fullName)
                                    .font(.headline)
                                if let description = repo.description {
                                    Text(description)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(2)
                                }
                                HStack(spacing: 12) {
                                    HStack(spacing: 3) {
                                        Image(systemName: "star.fill")
                                            .foregroundStyle(.yellow)
                                        Text(repo.stargazersCount.formatted())
                                    }
                                    HStack(spacing: 3) {
                                        Image(systemName: "clock.fill")
                                        Text(repo.updatedAt.formatted(date: .abbreviated, time: .omitted))
                                    }
                                }
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            }
                        }
                    }
                    .listStyle(.plain)
                    .navigationDestination(for: Repository.self) { repo in
                        DetailView(repository: repo)
                    }
                }

                Spacer()
            }
            .padding(.top)
            .navigationTitle("GitHub Search")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SearchView()
}
