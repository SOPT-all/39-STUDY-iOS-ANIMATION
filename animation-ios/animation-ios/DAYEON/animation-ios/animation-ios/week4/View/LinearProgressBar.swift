//
//  LinearProgressBar.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//
import SwiftUI

struct LinearProgressBar: View {
    let progress: Double

    var body: some View {
        ZStack {
            HorizontalLine()
                .stroke(Color(.systemGray5), style: StrokeStyle(lineWidth: 6, lineCap: .round))
            HorizontalLine()
                .trim(from: 0, to: progress)
                .stroke(.pink, style: StrokeStyle(lineWidth: 6, lineCap: .round))
        }
        .frame(height: 6)
        .padding(.horizontal, 3)
    }
}
