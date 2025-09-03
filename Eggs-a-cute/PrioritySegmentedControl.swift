//
//  PrioritySegmentedControl.swift
//  Eggs-a-cute
//
//  Created by bhargavvasist on 03/09/25.
//


import SwiftUI

struct PrioritySegmentedControl: View {
    @Binding var selection: Task.Priority

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Task.Priority.allCases, id: \.self) { value in
                Button(action: {
                    selection = value
                }) {
                    HStack(spacing: 6) {
                        Circle()
                            .fill(value.color)
                            .frame(width: 10, height: 10)
                        Text(value.rawValue)
                            .fontWeight(.medium)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(selection == value ? value.color.opacity(0.25) : Color.clear)
                    .foregroundColor(selection == value ? .primary : .secondary)
                    .contentShape(Rectangle())
                }
                .buttonStyle(PlainButtonStyle())
                .overlay(
                    Divider()
                        .background(Color.gray)
                        .opacity(value == Task.Priority.allCases.last ? 0 : 0.5),
                    alignment: .trailing
                )
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 7)
                .stroke(Color.secondary, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 7))
    }
}
