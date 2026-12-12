//
//  HomePage.swift
//  Lista de Compras
//
//  Created by murilo furlaneto on 10/12/26.
//

import SwiftUI



struct HomePage: View {
    @State private var nome: String = ""
    @State private var items: [ShoppingItem] = [
        ShoppingItem(name: "Detergente", isBought: false),
        ShoppingItem(name: "Arroz tipo 1", isBought: false),
        ShoppingItem(name: "Papel toalha", isBought: false),
        ShoppingItem(name: "Azeite", isBought: true),
        ShoppingItem(name: "Café moído", isBought: true)
    ]

    private let brandGreen = Color(red: 42 / 255, green: 73 / 255, blue: 0 / 255)
    private let pageBackground = Color(red: 250 / 255, green: 249 / 255, blue: 246 / 255)

    private var pendingItems: [ShoppingItem] {
        items.filter { !$0.isBought }
    }

    private var boughtItems: [ShoppingItem] {
        items.filter { $0.isBought }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Lista de Compras")
                    .font(.title)
                    .fontWeight(.bold)

                
                HStack(spacing: 12) {
                    TextField("Adicionar item...", text: $nome)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(Color.white, in: RoundedRectangle(cornerRadius: 16))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.gray.opacity(0.35), lineWidth: 1)
                        )
                        .onSubmit(addItem)

                    Button(action: addItem) {
                        Text("Adicionar")
                            .fontWeight(.semibold)
                            .padding(.vertical, 4)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(brandGreen)
                    .disabled(nome.trimmingCharacters(in: .whitespaces).isEmpty)
                }

                if !pendingItems.isEmpty {
                    ItemsSectionCard(
                        title: "PENDENTES",
                        items: pendingItems,
                        accentColor: brandGreen,
                        onToggle: toggleItem,
                        onDelete: deleteItem
                    )
                }

                if !boughtItems.isEmpty {
                    ItemsSectionCard(
                        title: "COMPRADOS",
                        items: boughtItems,
                        accentColor: brandGreen,
                        onToggle: toggleItem,
                        onDelete: deleteItem
                    )
                }
            }
            .padding(20)
        }
        .background(pageBackground)
    }

    private func addItem() {
        let trimmed = nome.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        withAnimation {
            items.insert(ShoppingItem(name: trimmed), at: 0)
            nome = ""
        }
    }

    private func toggleItem(_ item: ShoppingItem) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        withAnimation {
            items[index].isBought.toggle()
        }
    }

    private func deleteItem(_ item: ShoppingItem) {
        withAnimation {
            items.removeAll { $0.id == item.id }
        }
    }
}

private struct ItemsSectionCard: View {
    let title: String
    let items: [ShoppingItem]
    let accentColor: Color
    let onToggle: (ShoppingItem) -> Void
    let onDelete: (ShoppingItem) -> Void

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
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 4)

        
            VStack(spacing: 0) {
                ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                    HStack(spacing: 14) {
                     
                        Button {
                            onToggle(item)
                        } label: {
                            ZStack {
                                if item.isBought {
                                    Circle()
                                        .fill(accentColor)
                                        .frame(width: 24, height: 24)
                                    Image(systemName: "checkmark")
                                        .font(.system(size: 12, weight: .bold))
                                        .foregroundStyle(.white)
                                } else {
                                    Circle()
                                        .stroke(Color.gray.opacity(0.6), lineWidth: 1.8)
                                        .frame(width: 24, height: 24)
                                }
                            }
                        }
                        .buttonStyle(.plain)

                 
                        Text(item.name)
                            .font(.body)
                            .strikethrough(item.isBought, color: .secondary)
                            .foregroundStyle(item.isBought ? .secondary : .primary)

                        Spacer()

                        Button {
                            onDelete(item)
                        } label: {
                            Image(systemName: "trash")
                                .font(.body)
                                .foregroundStyle(.secondary)
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)

                  
                    if index < items.count - 1 {
                        Divider()
                    }
                }
            }
            .background(Color.white, in: RoundedRectangle(cornerRadius: 20))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.gray.opacity(0.25), lineWidth: 1)
            )
        }
    }
}

#Preview {
    HomePage()
}
