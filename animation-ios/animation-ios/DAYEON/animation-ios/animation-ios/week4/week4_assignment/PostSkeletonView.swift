//
//  PostSkeletonView.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//

import SwiftUI

struct PostSkeletonView: View {
    @State private var viewModel = PostViewModel()

    var body: some View {
        Group {
            switch viewModel.state {
            case .loading, .loaded:
                postList
            case .failed:
                failedView
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("실패 테스트") {
                    Task { await viewModel.load(shouldFail: true) }
                }
                .disabled(viewModel.isLoading)
            }
        }
        .animation(.default, value: viewModel.state)
        .task {
            await viewModel.load()
        }
    }

    private var postList: some View {
        List(viewModel.posts) { post in
            PostRow(post: post, isLoading: viewModel.isLoading)
        }
        .listStyle(.plain)
        .refreshable {
            await viewModel.load()
        }
    }

    private var failedView: some View {
        ContentUnavailableView {
            Label("불러오지 못했어요", systemImage: "wifi.exclamationmark")
        } description: {
            Text("네트워크 상태를 확인하고 다시 시도해 주세요.")
        } actions: {
            Button("다시 시도") {
                Task { await viewModel.load() }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

struct PostRow: View {
    let post: Post
    let isLoading: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(post.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 60, height: 60)
                .clipShape(.rect(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 6) {
                Text(post.title)
                    .font(.headline)
                Text(post.content)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 4)
        .redacted(reason: isLoading ? .placeholder : [])
        .phaseAnimator([1.0, 0.4]) { content, opacity in
            content.opacity(isLoading ? opacity : 1)
        } animation: { _ in
            .easeInOut(duration: 0.8)
        }
    }
}

#Preview {
    NavigationStack {
        PostSkeletonView()
    }
}
