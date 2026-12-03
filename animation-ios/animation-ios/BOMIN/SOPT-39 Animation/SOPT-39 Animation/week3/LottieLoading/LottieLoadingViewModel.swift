//
//  LottieLoadingViewModel.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 11/26/26.
//

import SwiftUI
import Observation

@MainActor
@Observable
final class LottieLoadingViewModel {
    var state: LottieLoadingState = .idle

    var statusText: String {
        switch state {
        case .idle: "대기 중"
        case .loading: "로딩 중"
        case .completed: "완료!"
        }
    }

    var buttonTitle: String {
        switch state {
        case .idle: "불러오기"
        case .loading: "불러오는 중..."
        case .completed: "완료"
        }
    }

    var isButtonDisabled: Bool {
        state == .loading
    }

    func startLoading() async {
        guard state != .loading else { return }
        state = .loading
        try? await Task.sleep(for: .seconds(2))
        state = .completed
    }

    func finishCompleted() {
        state = .idle
    }
}
