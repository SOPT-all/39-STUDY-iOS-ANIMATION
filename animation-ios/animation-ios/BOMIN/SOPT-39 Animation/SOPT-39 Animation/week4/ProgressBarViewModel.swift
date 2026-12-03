//
//  ProgressBarViewModel.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import Observation

@Observable
final class ProgressBarViewModel {
    private let totalSteps = 5
    private(set) var currentStep = 0

    var progress: Double {
        Double(currentStep) / Double(totalSteps)
    }

    var isCompleted: Bool {
        currentStep == totalSteps
    }

    func next() {
        guard !isCompleted else { return }
        currentStep += 1
    }
}
