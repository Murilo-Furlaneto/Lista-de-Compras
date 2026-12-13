//
//  Item.swift
//  Lista de Compras
//
//  Created by murilo furlaneto on 10/12/26.
//

import Foundation

import Foundation

struct ShoppingItem: Identifiable {
    let id: UUID
    var name: String
    var isBought: Bool
    var quantity: Int

    init(
        id: UUID = UUID(),
        name: String,
        isBought: Bool = false,
        quantity: Int = 1
    ) {
        self.id = id
        self.name = name
        self.isBought = isBought
        self.quantity = quantity
    }
}
