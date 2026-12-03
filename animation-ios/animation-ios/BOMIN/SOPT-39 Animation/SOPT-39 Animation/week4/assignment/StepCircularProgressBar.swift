//
//  StepCircularProgressBar.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import SwiftUI

struct StepCircularProgressBar: View {
    let progress: Double
    let percent: Int
    let percentText: String
    let color: Color

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color(.systemGray5), style: StrokeStyle(lineWidth: 6, lineCap: .round))
            Circle()
                .trim(from: 0, to: progress)
                .stroke(color, style: StrokeStyle(lineWidth: 6, lineCap: .round))
                .rotationEffect(.degrees(-90))
            Text(percentText)
                .font(.headline)
                .contentTransition(.numericText(value: Double(percent)))
        }
        .frame(width: 100, height: 100)
    }
}
