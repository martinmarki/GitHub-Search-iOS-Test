//
//  SearchView.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 16..
//

import SwiftUI
import GitHubNetworking

struct SearchView: View {
    @State private var searchText = ""
    @State private var viewModel = SearchViewModel(apiService: APIService())

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                SearchInputView(text: $searchText) {
                    Task { await viewModel.search(query: searchText) }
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
                            RepositoryRowView(repository: repo)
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
