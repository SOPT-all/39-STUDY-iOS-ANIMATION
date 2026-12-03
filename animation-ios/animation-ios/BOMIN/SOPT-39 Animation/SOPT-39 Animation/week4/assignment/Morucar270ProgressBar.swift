//
//  StepGaugeProgressBar.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import SwiftUI

struct Morucar270ProgressBar: View {
    let progress: Double
    let percent: Int
    let percentText: String
    let color: Color

    private let gaugeRatio = 270.0 / 360.0

    var body: some View {
        ZStack {
            ZStack {
                Circle()
                    .trim(from: 0, to: gaugeRatio)
                    .stroke(Color(.systemGray5), style: StrokeStyle(lineWidth: 6, lineCap: .round))
                Circle()
                    .trim(from: 0, to: progress * gaugeRatio)
                    .stroke(color, style: StrokeStyle(lineWidth: 6, lineCap: .round))
            }
            .rotationEffect(.degrees(135))

            Text("에너지 \(percentText)")
                .font(.headline)
                .contentTransition(.numericText(value: Double(percent)))
                .frame(maxHeight: .infinity, alignment: .bottom)
        }
        .frame(width: 200, height: 200)
    }
}

