//
//  ProfileSkeletonView.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import SwiftUI

struct ProfileSkeletonView: View {
    @State private var viewModel = ProfileViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(viewModel.profile.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 120)
                .clipShape(.rect(cornerRadius: 16))
                
            Text(viewModel.profile.name)
                .font(.title2.bold())
                
            Text(viewModel.profile.bio)
                .font(.body)
        }
        .redacted(reason: viewModel.isLoading ? .placeholder : [])
        .phaseAnimator([1.0, 0.4]) { content, opacity in
            content.opacity(viewModel.isLoading ? opacity : 1)
        } animation: { _ in
            .easeInOut(duration: 0.8)
        }
        .animation(.default, value: viewModel.isLoading)
        .task {
            await viewModel.load()
        }
    }
}
