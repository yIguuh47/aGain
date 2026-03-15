//
//  MainTabView.swift
//  aGain
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            AGainHomeView()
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
}

#Preview {
    MainTabView()
}
