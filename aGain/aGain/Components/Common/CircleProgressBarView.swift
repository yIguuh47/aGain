//
//  CircleProgressBarView.swift
//  aGain
//
//  Created by Igor Damasceno de Sousa on 02/03/26.
//

import SwiftUI

struct CircleProgressBarView: View {
    
    var currentAmount: Double
    var goalAmount: Double
    
    var progress: Double { currentAmount / goalAmount }
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                Circle()
                    .stroke(Color.blue.opacity(0.3), lineWidth: 10)
                
                Circle()
                    .trim(from: 0, to: CGFloat(min(progress, 1.0)))
                    .stroke(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color.blue.opacity(0.6),
                                Color.blue
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        style: StrokeStyle(lineWidth: 10, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                
                Text("\(Int(progress * 100))%")
                    .font(.largeTitle)
                    .fontWeight(.bold)
            }
            .padding()
            
            Text("Pior que ontem e melhor que amanhã.")
                .font(.system(.body))
                .fontWeight(.bold)
                .foregroundColor(.black.opacity(0.58))
                .multilineTextAlignment(.center)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: 268)
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(.white.opacity(0.2), lineWidth: 0.5)
        )
        .padding()
        .shadow(color: .black.opacity(0.2), radius: 16)
    }
}

#Preview {
    CircleProgressBarView(currentAmount: 50, goalAmount: 100)
}

