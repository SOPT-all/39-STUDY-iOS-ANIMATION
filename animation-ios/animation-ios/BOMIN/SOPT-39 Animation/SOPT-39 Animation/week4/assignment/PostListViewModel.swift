//
//  PostListViewModel.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import Observation

@MainActor
@Observable
final class PostListViewModel {
    enum State: Equatable {
        case loading
        case loaded([Post])
        case failed
    }

    private(set) var state: State = .loading

    var posts: [Post] {
        if case .loaded(let posts) = state {
            return posts
        }
        return Post.placeholders
    }

    var isLoading: Bool {
        state == .loading
    }

    var isFailed: Bool {
        state == .failed
    }

    func load(shouldFail: Bool = false) async {
        state = .loading
        try? await Task.sleep(for: .seconds(2))
        state = shouldFail ? .failed : .loaded(Post.samples)
    }
}
