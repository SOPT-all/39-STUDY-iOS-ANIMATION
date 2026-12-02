//
//  PostViewModel.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//

import Observation

enum Loading: Equatable {
    case loading
    case loaded
    case failed
}

@MainActor
@Observable
final class PostViewModel {
    private(set) var posts: [Post] = Post.placeholders
    private(set) var state: Loading = .loading

    var isLoading: Bool {
        state == .loading
    }

    func load(shouldFail: Bool = false) async {
        state = .loading
        posts = Post.placeholders
        try? await Task.sleep(for: .seconds(2))
        if shouldFail {
            state = .failed
            return
        }
        posts = Post.samples
        state = .loaded
    }
}
