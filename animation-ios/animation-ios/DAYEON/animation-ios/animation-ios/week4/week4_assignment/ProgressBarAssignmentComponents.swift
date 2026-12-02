//
//  ProgressBarAssignmentComponents.swift
//  animation-ios
//
//  Created by dayeon on 12/2/26.
//

import SwiftUI

struct CircularProgressBarAssignment: View {
    let progress: Double
    let tint: Color

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color(.systemGray5), style: StrokeStyle(lineWidth: 10, lineCap: .round))
            Circle()
                .trim(from: 0, to: progress)
                .stroke(tint, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .rotationEffect(.degrees(-90))
        }
        .frame(width: 100, height: 100)
    }
}

struct Circular270ProgressBar: View {
    let progress: Double
    let tint: Color

    var body: some View {
        ZStack {
            Circle()
                .trim(from: 0, to: 270.0 / 360.0)
                .stroke(Color(.systemGray5), style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .rotationEffect(.degrees(135))
            
            Circle()
                .trim(from: 0, to: progress * 270.0 / 360.0)
                .stroke(tint, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .rotationEffect(.degrees(135))
        }
        .frame(width: 100, height: 100)
    }
}

struct HorizontalLineAssignment: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: CGPoint(x: rect.minX, y: rect.midY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        }
    }
}

struct LinearProgressBarAssignment: View {
    let progress: Double
    let tint: Color

    var body: some View {
        ZStack {
            HorizontalLineAssignment()
                .stroke(Color(.systemGray5), style: StrokeStyle(lineWidth: 7, lineCap: .round))
            HorizontalLineAssignment()
                .trim(from: 0, to: progress)
                .stroke(tint, style: StrokeStyle(lineWidth: 7, lineCap: .round))
        }
        .frame(height: 6)
        .padding(.horizontal, 3)
    }
}
