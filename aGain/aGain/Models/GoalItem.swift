//
//  GoalItem.swift
//  aGain
//
//  Created by Igor Damasceno de Sousa on 14/03/26.
//

import Foundation
import SwiftUI

struct GoalItem: Identifiable {
    let id = UUID()
    let title: String
    let icon: String
    let value: String
    let goal: String
    let color: Color
    let buttonText: String
}
