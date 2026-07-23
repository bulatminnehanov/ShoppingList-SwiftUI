//
//  ShoppingDetailItem.swift
//  ShoppinngList
//
//  Created by Булат Миннеханов on 22.07.2026.
//

import Foundation

struct ShoppingDetailItem: Identifiable {
    let id: UUID
    let name: String
    let quantity: Int16
    var isBought: Bool
}
