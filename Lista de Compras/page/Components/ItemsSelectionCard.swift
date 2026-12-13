//
//  ItemsSelectionCard.swift
//  Lista de Compras
//
//  Created by murilo furlaneto on 13/12/26.
//

import SwiftUI

struct ItemsSectionCard: View {

    let title: String
    let items: [ShoppingItem]
    let accentColor: Color

    let onToggle: (ShoppingItem) -> Void
    let onDelete: (ShoppingItem) -> Void
    let onIncrement: (ShoppingItem) -> Void
    let onDecrement: (ShoppingItem) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            HStack {
                Text(title)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(.secondary)
                    .tracking(0.8)

                Spacer()

                Text("\(items.count)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            VStack(spacing: 0) {
                ForEach(Array(items.enumerated()), id: \.element.id) {
                    index, item in

                    ShoppingItemRow(
                        item: item,
                        accentColor: accentColor,
                        onToggle: { onToggle(item) },
                        onDelete: { onDelete(item) },
                        onIncrement: { onIncrement(item) },
                        onDecrement: { onDecrement(item) }
                    )

                    if index < items.count - 1 {
                        Divider()
                    }
                }
            }
            .background(
                Color(uiColor: .secondarySystemGroupedBackground),
                in: RoundedRectangle(cornerRadius: 20)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.primary.opacity(0.10), lineWidth: 1)
            }
        }
    }
}
#Preview("Seção de Produtos") {
    ItemsSectionCard(
        title: "PENDENTES",
        items: [
            ShoppingItem(name: "Detergente"),
            ShoppingItem(name: "Arroz tipo 1"),
            ShoppingItem(name: "Papel toalha")
        ],
        accentColor: .green,
        onToggle: { _ in },
        onDelete: { _ in },
        onIncrement: { _ in },
        onDecrement: { _ in }
    )
    .padding()
}
