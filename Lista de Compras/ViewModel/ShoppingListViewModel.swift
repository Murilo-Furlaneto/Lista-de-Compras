//
//  ShoppingListViewModel.swift
//  Lista de Compras
//
//  Created by murilo furlaneto on 13/12/26.
//

import SwiftUI
import Observation

@Observable
@MainActor
final class ShoppingListViewModel {

     var nome: String = ""

     var items: [ShoppingItem] = [
        ShoppingItem(name: "Detergente"),
        ShoppingItem(name: "Arroz tipo 1"),
        ShoppingItem(name: "Papel toalha"),
        ShoppingItem(name: "Azeite", isBought: true),
        ShoppingItem(name: "Café moído", isBought: true)
    ]

    var pendingItems: [ShoppingItem] {
        items.filter { !$0.isBought }
    }

    var boughtItems: [ShoppingItem] {
        items.filter { $0.isBought }
    }

    func addItem() {
        let trimmed = nome.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmed.isEmpty else { return }

        withAnimation {
            items.append(ShoppingItem(name: trimmed))
            nome = ""
        }
    }

    func toggleItem(_ item: ShoppingItem) {
        guard let index = items.firstIndex(
            where: { $0.id == item.id }
        ) else { return }

        withAnimation {
            items[index].isBought.toggle()
        }
    }

    func deleteItem(_ item: ShoppingItem) {
        withAnimation {
            items.removeAll { $0.id == item.id }
        }
    }

    func incrementQuantity(_ item: ShoppingItem) {
        guard !item.isBought else { return }

        guard let index = items.firstIndex(
            where: { $0.id == item.id }
        ) else { return }

        items[index].quantity += 1
    }

    func decrementQuantity(_ item: ShoppingItem) {
        guard !item.isBought, item.quantity > 1 else { return }

        guard let index = items.firstIndex(
            where: { $0.id == item.id }
        ) else { return }

        items[index].quantity -= 1
    }
}
#Preview("ViewModel") {
    @Previewable @State var viewModel = ShoppingListViewModel()

    VStack(alignment: .leading) {
        Text("Total de itens: \(viewModel.items.count)")

        Text("Pendentes: \(viewModel.pendingItems.count)")

        Text("Comprados: \(viewModel.boughtItems.count)")
    }
    .padding()
}
