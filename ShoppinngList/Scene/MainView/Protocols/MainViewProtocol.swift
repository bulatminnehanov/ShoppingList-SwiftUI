//
//  MainViewProtocol.swift
//  ShoppinngList
//
//  Created by Булат Миннеханов on 22.07.2026.
//

import Foundation

protocol MainViewProtocol: ObservableObject {
    var items:[ShoppingDetailItem] { get }
    var newName: String { get set }
    var newQuantity: Int16? { get set }
    var editQuantity: Int16? { get set }
    
    func createShoppingItem()
    func fetchAllShoppingItem()
    func isBoughtStat(id: UUID, isBought: Bool)
    func deleteShoppingItem(id: UUID) throws
    func updateQuantity(id: UUID)
}
