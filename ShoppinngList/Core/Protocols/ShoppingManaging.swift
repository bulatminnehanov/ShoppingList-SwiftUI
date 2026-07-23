//
//  ManagerProtocol.swift
//  ShoppinngList
//
//  Created by Булат Миннеханов on 22.07.2026.
//

import Foundation

protocol ShoppingManaging {
    func createShoppingItem(name: String, quantity: Int16)
    func fetchAllShoppingItem() -> [ShoppingDetailItem]
    func isBoughtStat(id: UUID, isBought: Bool)
    func deleteShoppingItem(id: UUID) throws
    func updateQuantity(id: UUID, quantity: Int16)
}
