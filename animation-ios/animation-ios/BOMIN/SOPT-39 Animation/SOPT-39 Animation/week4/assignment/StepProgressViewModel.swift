//
//  StepProgressViewModel.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import Observation

@Observable
final class StepProgressViewModel {
    private let totalSteps = 5
    private(set) var currentStep = 0

    var progress: Double {
        Double(currentStep) / Double(totalSteps)
    }

    var percent: Int {
        Int((progress * 100).rounded())
    }

    var percentText: String {
        "\(percent)%"
    }

    var isCompleted: Bool {
        currentStep == totalSteps
    }

    var isFirst: Bool {
        currentStep == 0
    }

    func next() {
        guard !isCompleted else { return }
        currentStep += 1
    }

    func previous() {
        guard !isFirst else { return }
        currentStep -= 1
    }
}
