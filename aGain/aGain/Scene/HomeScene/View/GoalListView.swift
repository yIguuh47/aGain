//
//  GoalListView.swift
//  aGain
//
//  Created by Igor Damasceno de Sousa on 14/03/26.
//

import SwiftUI

struct GoalListView: View {
    let columns = [
            GridItem(.flexible(), spacing: 16),
            GridItem(.flexible(), spacing: 16)
        ]
        
        let myTrackers = [
            GoalItem(title: "HIDRATAÇÃO", icon: "drop.fill", value: "2.5L", goal: "3.0L", color: .blue, buttonText: "+ 250ml"),
            GoalItem(title: "VITAMINAS", icon: "pills.fill", value: "3/5", goal: "tomadas", color: .green, buttonText: "Checklist"),
            GoalItem(title: "TREINO", icon: "dumbbell.fill", value: "Perna & Core", goal: "07:30", color: .orange, buttonText: "Ver Resumo"),
            GoalItem(title: "ESTUDOS", icon: "book.fill", value: "2h 15m", goal: "foco total", color: .purple, buttonText: "Iniciar Sessão")
        ]
        
        var body: some View {
            ScrollView {
                VStack(alignment: .leading) {
                    LazyVGrid(columns: columns) {
                        ForEach(myTrackers) { tracker in
                            GoalCardView(item: tracker)
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .foregroundColor(.black)
        }
}

#Preview {
    GoalListView()
}
