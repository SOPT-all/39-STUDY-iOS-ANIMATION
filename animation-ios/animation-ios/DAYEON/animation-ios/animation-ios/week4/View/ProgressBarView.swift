//
//  ProgressBarView.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//
import SwiftUI

struct ProgressBarView: View {
    @State private var viewModel = ProgressBarViewModel()

    var body: some View {
        VStack(spacing: 80) {
            LinearProgressBar(progress: viewModel.progress)
            CircularProgressBar(progress: viewModel.progress)
            Button("다음") {
                withAnimation(.easeInOut(duration: 0.5)) {
                    viewModel.next()
                }
            }
            .font(.headline)
            .disabled(viewModel.isCompleted)
        }
        .padding()
    }
}

#Preview {
    ProgressBarView()
}
