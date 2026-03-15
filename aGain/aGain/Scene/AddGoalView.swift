//
//  AddGoalView.swift
//  aGain
//

import SwiftUI

struct AddGoalView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 60))
                    .foregroundStyle(.tint)
                Text("Adicionar novas metas")
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("Aqui você poderá criar e configurar novas metas.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.white)
            .navigationTitle("Nova meta")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AddGoalView()
}
