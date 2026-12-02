//
//  ProgressBarAssignmentView.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//

import SwiftUI

struct ProgressBarAssignmentView: View {
    @State private var viewModel = ProgressBarAssignmentViewModel()

    private var barColor: Color {
        viewModel.isCompleted ? .green : .pink
    }
    
    var body: some View {
        VStack(spacing: 80) {
            LinearProgressBarAssignment(progress: viewModel.progress, tint: barColor)
            
            ZStack(alignment: .center){
                CircularProgressBarAssignment(progress: viewModel.progress, tint: barColor)
                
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
    ProgressBarAssignmentView()
}
