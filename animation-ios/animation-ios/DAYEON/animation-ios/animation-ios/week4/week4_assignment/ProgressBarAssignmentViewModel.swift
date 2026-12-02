//
//  ProgressBarAssignmentViewModel.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//

import Observation

@Observable
final class ProgressBarAssignmentViewModel {
    private let totalSteps = 5
    private(set) var currentStep = 0

    var progress: Double {
        Double(currentStep) / Double(totalSteps)
    }
    
    var percent: Int {
        Int((progress * 100))
    }
    
    var percentText: String {
        "\(percent)%"
    }

    var isCompleted: Bool {
        currentStep == totalSteps
    }
    
    var isEmpty: Bool {
        currentStep == 0
    }

    func next() {
        guard !isCompleted else { return }
        currentStep += 1
    }
    
    func previous() {
        guard !isEmpty else { return }
        currentStep -= 1
    }
}
