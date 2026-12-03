//
//  PostSkeletonListView.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import SwiftUI

struct PostSkeletonListView: View {
    @State private var viewModel = PostListViewModel()
    
    var body: some View {
        ZStack {
            if viewModel.isFailed {
                failedView
            } else {
                postList
            }
        }
        .overlay(alignment: .bottomTrailing) {
            Button("실패 테스트") {
                Task {
                    await viewModel.load(shouldFail: true)
                }
            }
            .buttonStyle(.bordered)
            .padding()
        }
        .task {
            await viewModel.load()
        }
    }
    
    private var postList: some View {
        List(viewModel.posts) { post in
            PostRow(post: post)
        }
        .listStyle(.plain)
        .redacted(reason: viewModel.isLoading ? .placeholder : [])
        .phaseAnimator([1.0, 0.4]) { content, opacity in
            content.opacity(viewModel.isLoading ? opacity : 1)
        } animation: { _ in
                .easeInOut(duration: 0.8)
        }
        .animation(.default, value: viewModel.isLoading)
        .refreshable {
            await viewModel.load()
        }
    }
    
    private var failedView: some View {
        VStack{
            Text("로딩에 실패했어요")
            Button("다시 시도") {
                Task {
                    await viewModel.load()
                }
            }
            .buttonStyle(.borderedProminent)
            
        }
       
    }
}


private struct PostRow: View {
    let post: Post
    
    var body: some View {
        HStack(spacing: 12) {
            Image(post.imageName)
                .resizable()
                .scaledToFill()
                .frame(width: 56, height: 56)
                .clipShape(.rect(cornerRadius: 12))
            
            VStack(alignment: .leading, spacing: 6) {
                Text(post.title)
                    .font(.headline)
                Text(post.content)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
