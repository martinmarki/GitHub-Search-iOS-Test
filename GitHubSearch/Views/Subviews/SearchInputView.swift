//
//  SearchInputView.swift
//  GitHubSearch
//
//  Created by Martin on 2026. 03. 17..
//

import SwiftUI

struct SearchInputView: View {
    @Binding var text: String
    @Environment(\.colorScheme) private var colorScheme
    let onSearch: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                TextField("Search by name, owner, or topic", text: $text)
                    .textFieldStyle(.plain)
                    .submitLabel(.search)
                    .onSubmit(onSearch)
                if !text.isEmpty {
                    Button {
                        text = ""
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

            Button(action: onSearch) {
                Label("Search", systemImage: "magnifyingglass")
                    .fontWeight(.semibold)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(text.isEmpty)
        }
    }
}
