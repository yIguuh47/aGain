//
//  aGainHomeView.swift
//  aGain
//
//  Created by Igor Damasceno de Sousa on 06/03/26.
//

import SwiftUI

struct AGainHomeView: View {
    var body: some View {
        TabView {
            homeContent
                .tabItem {
                    Label("Lista de metas", systemImage: "list.bullet")
                }

            AddGoalView()
                .tabItem {
                    Label("Adicionar metas", systemImage: "plus.circle.fill")
                }

            PerformanceHistoryView()
                .tabItem {
                    Label("Histórico", systemImage: "chart.line.uptrend.xyaxis")
                }
        }
    }

    private var homeContent: some View {
        VStack(spacing: 0) {
            CustomToolbarView()

            ScrollView {
                HStack {
                    CircleProgressBarView(currentAmount: 10, goalAmount: 100)
                }

                GoalHeaderView()

                Spacer()

                GoalListView()
            }
        }
    }
}

#Preview {
    AGainHomeView()
}
