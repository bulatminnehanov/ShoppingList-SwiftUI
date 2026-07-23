//
//  MainViewModel.swift
//  ShoppinngList
//
//  Created by Булат Миннеханов on 22.07.2026.
//

import Foundation
import Combine

@MainActor
final class MainViewModel: MainViewProtocol {
    private let manager: ShoppingManaging
    @Published private(set) var items: [ShoppingDetailItem] = []
    @Published var newName: String = ""
    @Published var newQuantity: Int16? = nil
    @Published var editQuantity: Int16? = nil
    
    init(manager: ShoppingManaging = CoreDataManager.shared) {
        self.manager = manager
        fetchAllShoppingItem()
    }
}

extension MainViewModel {
    func createShoppingItem() {
        manager.createShoppingItem(name: newName, quantity: newQuantity ?? 1)
        fetchAllShoppingItem()
        newName = ""
        newQuantity = nil
    }
    
    func fetchAllShoppingItem() {
        items = manager.fetchAllShoppingItem()
    }
    
    func isBoughtStat(id: UUID, isBought: Bool) {
        manager.isBoughtStat(id: id, isBought: isBought)
        fetchAllShoppingItem()
    }
    
    func deleteShoppingItem(id: UUID) throws {
        try manager.deleteShoppingItem(id: id)
        fetchAllShoppingItem()
    }
    
    func updateQuantity(id: UUID) {
        manager.updateQuantity(id: id, quantity: editQuantity ?? 1)
        fetchAllShoppingItem()
        editQuantity = nil
    }
}
