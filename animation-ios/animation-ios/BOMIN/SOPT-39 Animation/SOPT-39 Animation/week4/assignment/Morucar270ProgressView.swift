//
//  StepGaugeProgressView.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import SwiftUI

struct Morucar270ProgressView: View {
    @State private var viewModel = StepProgressViewModel()

    var body: some View {
        VStack(spacing: 80) {
            Morucar270ProgressBar(
                progress: viewModel.progress,
                percent: viewModel.percent,
                percentText: viewModel.percentText,
                color: barColor
            )
            .overlay {
                Image(.morucarRemove)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
            }

            HStack(spacing: 16) {
                Button("놀기") {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        viewModel.previous()
                    }
                }
                .disabled(viewModel.isFirst)

                Button("밥먹기") {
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
