//
//  ProgressBarViewModel.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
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
