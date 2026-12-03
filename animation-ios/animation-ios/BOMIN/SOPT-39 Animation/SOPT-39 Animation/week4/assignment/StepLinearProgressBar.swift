//
//  StepLinearProgressBar.swift
//  SOPT-39 Animation
//
//  Created by 김보민 on 12/3/26.
//

import SwiftUI

struct StepLinearProgressBar: View {
    let progress: Double
    let color: Color

    var body: some View {
        ZStack {
            HorizontalLine()
                .stroke(Color(.systemGray5), style: StrokeStyle(lineWidth: 6, lineCap: .round))
            HorizontalLine()
                .trim(from: 0, to: progress)
                .stroke(color, style: StrokeStyle(lineWidth: 6, lineCap: .round))
        }
        .frame(height: 6)
        .padding(.horizontal, 3)
    }
}
