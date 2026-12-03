//
//  StepProgressView.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import SwiftUI

struct StepProgressView: View {
    @State private var viewModel = StepProgressViewModel()

    var body: some View {
        VStack(spacing: 80) {
            StepLinearProgressBar(
                progress: viewModel.progress,
                color: barColor
            )
            StepCircularProgressBar(
                progress: viewModel.progress,
                percent: viewModel.percent,
                percentText: viewModel.percentText,
                color: barColor
            )

            HStack(spacing: 16) {
                Button("이전") {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        viewModel.previous()
                    }
                }
                .disabled(viewModel.isFirst)

                Button("다음") {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        viewModel.next()
                    }
                }
                .disabled(viewModel.isCompleted)
            }
            .font(.headline)
        }
        .padding()
    }

    private var barColor: Color {
        viewModel.isCompleted ? .green : .pink
    }
}

#Preview {
    StepProgressView()
}
