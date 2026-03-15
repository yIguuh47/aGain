//
//  GoalHeaderView.swift
//  aGain
//
//  Created by Igor Damasceno de Sousa on 10/03/26.
//

import SwiftUI

struct GoalHeaderView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Suas metas")
                    .font(.title3)
                    .bold()
                Spacer()
                Button("Ver todos") { }
                    .font(.default)
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    GoalHeaderView()
}
