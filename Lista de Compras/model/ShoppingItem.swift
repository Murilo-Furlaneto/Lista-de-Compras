//
//  Item.swift
//  Lista de Compras
//
//  Created by murilo furlaneto on 10/12/26.
//

import Foundation

struct ShoppingItem: Identifiable {
    let id = UUID()
    var name: String
    var isBought: Bool = false
}
