import SwiftUI

struct HomePage: View {

    @State private var viewModel = ShoppingListViewModel()

    @Environment(\.colorScheme) private var colorScheme

    private var brandGreen: Color {
        colorScheme == .dark
        ? Color(red: 0.48, green: 0.72, blue: 0.28)
        : Color(red: 42.0 / 255, green: 73.0 / 255, blue: 0)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                Text("Lista de Compras")
                    .font(.title)
                    .fontWeight(.bold)

                AddItemField(
                    nome: $viewModel.nome,
                    accentColor: brandGreen,
                    onAdd: viewModel.addItem
                )

                if !viewModel.pendingItems.isEmpty {
                    ItemsSectionCard(
                        title: "PENDENTES",
                        items: viewModel.pendingItems,
                        accentColor: brandGreen,
                        onToggle: viewModel.toggleItem,
                        onDelete: viewModel.deleteItem,
                        onIncrement: viewModel.incrementQuantity,
                        onDecrement: viewModel.decrementQuantity
                    )
                }

                if !viewModel.boughtItems.isEmpty {
                    ItemsSectionCard(
                        title: "COMPRADOS",
                        items: viewModel.boughtItems,
                        accentColor: brandGreen,
                        onToggle: viewModel.toggleItem,
                        onDelete: viewModel.deleteItem,
                        onIncrement: viewModel.incrementQuantity,
                        onDecrement: viewModel.decrementQuantity
                    )
                }

                if viewModel.items.isEmpty {
                    Text("Sua lista está vazia. Adicione seu primeiro item.")
                        .foregroundStyle(.secondary)
                }
            }
            .padding(20)
        }
        .background(Color(uiColor: .systemGroupedBackground))
    }
}

#Preview("Modo Claro") {
    HomePage()
        .preferredColorScheme(.light)
}

#Preview("Modo Escuro") {
    HomePage()
        .preferredColorScheme(.dark)
}
