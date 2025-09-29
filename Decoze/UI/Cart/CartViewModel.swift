//
//  CartViewModel.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 27.09.25.
//

import Foundation

protocol CartViewModelDelegate: AnyObject {
    func reloadTableView()
    func updateTotals(subtotal: Double, total: Double)
    func toggleEmptyState(isEmpty: Bool)
}

enum CartCellType {
    case category(item: CartProductTableViewCell.Item, count: Int)
}

final class CartViewModel {
    
    weak var delegate: CartViewModelDelegate?
    
    private(set) var cellTypes: [CartCellType] = []
    
    init() {
        updateCart()
    }
    
    private func updateCart() {
        CartManager.shared.onCartUpdated = { [weak self] in
            guard let self else { return }
            let cart = CartManager.shared.getCart()
            self.cellTypes = cart
            self.delegate?.toggleEmptyState(isEmpty: cart.isEmpty)
            self.calculateTotals()
            self.delegate?.reloadTableView()
        }
    }
    
    func updateItemCount(for id: String, count: Int) {
        CartManager.shared.updateItem(withId: id, count: count)
    }
    
    private func calculateTotals() {
        var subtotal: Double = 0
        for cellType in cellTypes {
            switch cellType {
            case .category(let item, let count):
                let priceString = item.price.replacingOccurrences(of: "$", with: "").trimmingCharacters(in: .whitespaces)
                guard let price = Double(priceString) else { continue }
                subtotal += price * Double(count)
            }
        }
        let tax: Double = 25
        let delivery: Double = 100
        let total = subtotal + tax + delivery
        
        delegate?.updateTotals(subtotal: subtotal, total: total)
    }
}
