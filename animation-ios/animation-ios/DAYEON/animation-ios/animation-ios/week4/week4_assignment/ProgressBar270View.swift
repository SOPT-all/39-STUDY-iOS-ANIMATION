//
//  ProgressBar270View.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//

import SwiftUI

struct ProgressBar270View: View {
    @State private var viewModel = ProgressBarAssignmentViewModel()

    private var barColor: Color {
        viewModel.isCompleted ? .green : .orange
    }
    
    var body: some View {
        VStack(spacing: 80) {
            ZStack(alignment: .center){
                Circular270ProgressBar(progress: viewModel.progress, tint: barColor)
                
                Text(viewModel.percentText)
                    .font(.title2.bold())
                    .contentTransition(.numericText(value: Double(viewModel.percent)))
            }
            
            
            HStack(spacing: 20) {
                Button("이전") {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        viewModel.previous()
                    }
                }
                .font(.headline)
                .disabled(viewModel.isEmpty)
                
                Button("다음") {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        viewModel.next()
                    }
                }
                .font(.headline)
                .disabled(viewModel.isCompleted)
            }
        }
        .padding()
    }
}

#Preview {
    ProgressBar270View()
}
