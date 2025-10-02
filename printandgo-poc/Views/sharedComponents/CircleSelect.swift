//
//  circleSelect.swift
//  printandgo-poc
//
//  Created by Kevin Vermeulen on 02/10/2025.
//
import SwiftUI

struct CircleSelect: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    var spacerOn: Bool = true
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(isSelected ? .main : .gray)
                    .font(.system(size: 40))
                
                Text(title)
                    .foregroundColor(.primary)
                    .font(.system(size: 16))
                if spacerOn {
                    Spacer()
                }
            }
        }
    }
}
