//
//  CoreDataManager.swift
//  ShoppinngList
//
//  Created by Булат Миннеханов on 22.07.2026.
//

import Foundation
import CoreData

final class CoreDataManager: ShoppingManaging {
    
    static let shared = CoreDataManager()
    private init() {}
    
    lazy var persistentContainer: NSPersistentContainer = {
        let conteiner = NSPersistentContainer(name: "ShoppingData")
        conteiner.loadPersistentStores { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Не удалось загрузить хранилище: \(error)")
            }
        }
        return conteiner
    }() 
    
    var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }
    
    func saveContext() {
        guard viewContext.hasChanges else { return }
        do {
            try viewContext.save()
        } catch {
            print("Ошибка сохранения: \(error)")
        }
    }
}

extension CoreDataManager {
    func createShoppingItem(name: String, quantity: Int16) {
        let item = ShoppingItem(context: viewContext)
        item.id = UUID()
        item.name = name
        item.quantity = quantity
        item.isBought = false
        saveContext()
    }
    
    func fetchAllShoppingItem() -> [ShoppingDetailItem] {
        let items = (try? viewContext.fetch(ShoppingItem.fetchRequest())) ?? []
        return items.map { item in
            ShoppingDetailItem(id: item.id ?? UUID(), name: item.name ?? "", quantity: item.quantity, isBought: item.isBought)
        }.sorted{ !$0.isBought && $1.isBought }
    }
    
    func isBoughtStat(id: UUID, isBought: Bool) {
        let request = ShoppingItem.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
        guard let item = try? viewContext.fetch(request).first else { return }
        item.isBought = isBought
        saveContext()
    }
    
    func deleteShoppingItem(id: UUID) throws {
        let request = ShoppingItem.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
        guard let item = try? viewContext.fetch(request).first else { return }
        viewContext.delete(item)
        saveContext()
    }
    
    func updateQuantity(id: UUID, quantity: Int16) {
        let request = ShoppingItem.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id as CVarArg)
        guard let item = try? viewContext.fetch(request).first else { return }
        item.quantity = quantity
        saveContext()
    }
}
