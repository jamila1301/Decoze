//
//  CartManager.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 25.09.25.
//

import Foundation

class CartManager {
    static let shared = CartManager()
    
    private var cart: [CartCellType] = []
    
    var onCartUpdated: (() -> Void)?
    
    private init() {}
    
    func addItem(_ item: CartProductTableViewCell.Item) {
        if let index = cart.firstIndex(where: { cartItem in
            if case .category(let existingItem, _) = cartItem {
                return existingItem.id == item.id
            }
            return false
        }) {
            if case .category(let existingItem, let count) = cart[index] {
                cart[index] = .category(item: existingItem, count: count + 1)
            }
        } else {
            cart.append(.category(item: item, count: 1))
        }
        DispatchQueue.main.async {
            self.onCartUpdated?()
        }
    }
    
    func updateItem(withId id: String, count: Int) {
        if let index = cart.firstIndex(where: { cartItem in
            if case .category(let existingItem, _) = cartItem {
                return existingItem.id == id
            }
            return false
        }) {
            if case .category(let existingItem, _) = cart[index] {
                cart[index] = .category(item: existingItem, count: count)
            }
            
            DispatchQueue.main.async {
                self.onCartUpdated?()
            }
        }
    }
    
    func getCart() -> [CartCellType] {
        return cart
    }
}
