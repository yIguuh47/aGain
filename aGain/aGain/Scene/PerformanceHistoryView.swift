//
//  PerformanceHistoryView.swift
//  aGain
//

import SwiftUI

struct PerformanceHistoryView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.system(size: 60))
                    .foregroundStyle(.tint)
                Text("Histórico de desempenho")
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("Acompanhe sua evolução ao longo do tempo.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.white))
            .navigationTitle("Histórico")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    PerformanceHistoryView()
}
