//
//  ShoppingItem+CoreDataClass.swift
//  ShoppinngList
//
//  Created by Булат Миннеханов on 22.07.2026.
//
//

public import Foundation
public import CoreData

public typealias ShoppingItemCoreDataClassSet = NSSet

@objc(ShoppingItem)
public class ShoppingItem: NSManagedObject {

}
extension ShoppingItem: Identifiable {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ShoppingItem> {
        return NSFetchRequest<ShoppingItem>(entityName: "ShoppingItem")
    }

    @NSManaged public var id: UUID?
    @NSManaged public var name: String?
    @NSManaged public var quantity: Int16
    @NSManaged public var isBought: Bool

}
