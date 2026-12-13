//
//  ShoppingItemRow.swift
//  Lista de Compras
//
//  Created by murilo furlaneto on 13/12/26.
//


import SwiftUI

struct ShoppingItemRow: View {

    let item: ShoppingItem
    let accentColor: Color

    let onToggle: () -> Void
    let onDelete: () -> Void
    let onIncrement: () -> Void
    let onDecrement: () -> Void

    var body: some View {
        HStack(spacing: 14) {

            Button(action: onToggle) {
                ZStack {
                    Circle()
                        .fill(item.isBought ? accentColor : .clear)
                        .frame(width: 24, height: 24)
                        .overlay {
                            Circle()
                                .stroke(
                                    item.isBought ? accentColor : .secondary,
                                    lineWidth: 1.8
                                )
                        }

                    if item.isBought {
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(.white)
                    }
                }
            }
            .buttonStyle(.plain)

            Text(item.name)
                .strikethrough(item.isBought)
                .foregroundStyle(
                    item.isBought ? .secondary : .primary
                )

            Spacer()

            HStack(spacing: 12) {
                Button("-", action: onDecrement)
                    .disabled(item.isBought || item.quantity <= 1)

                Text("\(item.quantity)")
                    .monospacedDigit()

                Button("+", action: onIncrement)
                    .disabled(item.isBought)
            }
            .foregroundStyle(.secondary)
            .buttonStyle(.plain)

            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 16)
    }
}

#Preview("Item Pendente") {
    ShoppingItemRow(
        item: ShoppingItem(name: "Detergente"),
        accentColor: .green,
        onToggle: {},
        onDelete: {},
        onIncrement: {},
        onDecrement: {}
    )
    .padding()
}

#Preview("Item Comprado") {
    ShoppingItemRow(
        item: ShoppingItem(
            name: "Arroz tipo 1",
            isBought: true
        ),
        accentColor: .green,
        onToggle: {},
        onDelete: {},
        onIncrement: {},
        onDecrement: {}
    )
    .padding()
}
