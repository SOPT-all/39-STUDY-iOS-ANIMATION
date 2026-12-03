//
//  LottieLoadingView.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 11/26/26.
//

import SwiftUI
import Lottie

struct LottieLoadingView: View {
    @State private var viewModel = LottieLoadingViewModel()

    var body: some View {
        VStack(spacing: 24) {
            lottie
                .frame(width: 200, height: 200)

            Text(viewModel.statusText)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button {
                Task {
                    await viewModel.startLoading()
                }
            } label: {
                Text(viewModel.buttonTitle)
                    .frame(maxWidth: .infinity, minHeight: 52)
            }
            .buttonStyle(.borderedProminent)
            .buttonBorderShape(.capsule)
            .disabled(viewModel.isButtonDisabled)
            .padding(.horizontal, 40)
        }
    }

    @ViewBuilder
    private var lottie: some View {
        switch viewModel.state {
        case .idle:
            LottieView(animation: .named("Loading Dots Blue"))
                .resizable()
                .scaledToFit()

        case .loading:
            LottieView(animation: .named("Loading Dots Blue"))
                .playing(loopMode: .loop)
                .resizable()
                .scaledToFit()

        case .completed:
            LottieView(animation: .named("Success Check"))
                .playing(loopMode: .playOnce)
                .animationDidFinish { completed in
                    if completed {
                        viewModel.finishCompleted()
                    }
                }
                .resizable()
                .scaledToFit()
        }
    }
}

#Preview {
    LottieLoadingView()
}
