//
//  CircularProgressBar.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//
import SwiftUI

struct CircularProgressBar: View {
    let progress: Double

    var body: some View {
        ZStack {
            Circle()
                .stroke(.black.opacity(0.4), style: StrokeStyle(lineWidth: 3, lineCap: .round))
            Circle()
                .trim(from: 0, to: progress)
                .stroke(.red, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }
        .frame(width: 100, height: 100)
    }
}
