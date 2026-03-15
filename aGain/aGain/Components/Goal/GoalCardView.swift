//
//  GoalCardView.swift
//  aGain
//
//  Created by Igor Damasceno de Sousa on 10/03/26.
//

import SwiftUI

struct GoalCardView: View {

    let item: GoalItem

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Cabeçalho: Ícone e Título
            HStack {
                Image(systemName: item.icon)
                    .foregroundColor(item.color)
                Text(item.title)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.gray)
                Spacer()
            }.padding()

            // Valor Central
            HStack(alignment: .lastTextBaseline, spacing: 4) {
                Text(item.value)
                    .font(.title2)
                    .bold()
                Text("/ \(item.goal)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }.padding(.horizontal)

            // Barra de Progresso Simples
            Capsule()
                .fill(Color.gray.opacity(0.2))
                .frame(height: 6)
                .overlay(alignment: .leading) {
                    Capsule()
                        .fill(item.color)
                        .frame(width: 80)
                }.padding(.horizontal)

            // Botão de Ação
            Button(action: {}) {
                Text(item.buttonText)
                    .font(.caption)
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(Color.white.opacity(0.05))
                    .cornerRadius(10)
            }.padding(.horizontal)
        }
        .frame(width: 180, height: 180)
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
    GoalCardView(item: GoalItem(title: "HIDRATAÇÃO", icon: "drop.fill", value: "2.5L", goal: "3.0L", color: .blue, buttonText: "+ 250ml"))
}
