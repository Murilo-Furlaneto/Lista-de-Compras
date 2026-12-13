//
//  AddItemField.swift
//  Lista de Compras
//
//  Created by murilo furlaneto on 13/12/26.
//

import SwiftUI

struct AddItemField: View {

    @Binding var nome: String
    let accentColor: Color
    let onAdd: () -> Void

    var body: some View {
        HStack(spacing: 12) {

            TextField("Adicionar item...", text: $nome)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(
                    Color(uiColor: .secondarySystemGroupedBackground),
                    in: RoundedRectangle(cornerRadius: 16)
                )
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.primary.opacity(0.12), lineWidth: 1)
                }
                .onSubmit(onAdd)

            Button(action: onAdd) {
                Text("Adicionar")
                    .fontWeight(.semibold)
            }
            .buttonStyle(.borderedProminent)
            .tint(accentColor)
            .disabled(nome.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
    }
}

#Preview("Campo de Adição") {
    @Previewable @State var nome = ""

    AddItemField(
        nome: $nome,
        accentColor: .green,
        onAdd: {}
    )
    .padding()
}
