//
//  CategoryViewModel.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 27.09.25.
//

import Foundation

protocol CategoryViewModelDelegate: AnyObject {
    func reloadTableView()
}

enum CategoryCellType {
    case category(CategoryCategoriesTableViewCell.Item)
    case separate
    case items(CategoryItemsTableViewCell.Item)
}

final class CategoryViewModel {
    
    weak var delegate: CategoryViewModelDelegate?
    
    private(set) var allProducts: [Product] = []
    private(set) var filteredProducts: [Product] = []
    private(set) var cellTypes: [CategoryCellType] = []
    
    private let categoryMap: [String: [String]] = [
        "Bedroom": ["matress", "wardrove"],
        "Bath": ["vanitory", "mirror"],
        "Living Room": ["sofa", "lamp", "tv table", "desk"],
        "Kitchen": ["kitchen", "stool", "garden"],
        "Dining": ["table", "chair"]
    ]
    
    init() {
        setupInitialCellTypes()
        fetchAllProducts()
    }
    
    private func setupInitialCellTypes() {
        cellTypes = [
            .category(.init(categoryList: [
                .init(title: "All"),
                .init(title: "Bedroom"),
                .init(title: "Bath"),
                .init(title: "Living Room"),
                .init(title: "Kitchen"),
                .init(title: "Dining")
            ])),
            .separate,
            .items(.init(itemsList: []))
        ]
    }
    
    func fetchAllProducts() {
        Task { [weak self] in
            guard let self else { return }
            do {
                let model = try await ProductsNetworkService.shared.fetchProducts(limit: 100)
                if let products = model.data {
                    self.allProducts = products
                    self.filteredProducts = products
                    self.updateItemsCell()
                }
            } catch {
                print(error)
            }
        }
    }

    
    private func updateItemsCell() {
        let items = filteredProducts.map { product in
            CategoryItemsCollectionViewCell.Item(
                id: product.id ?? UUID().uuidString,
                image: product.image_path ?? "",
                title: product.category ?? "",
                productName: product.name ?? "",
                price: String(format: "$ %.2f", product.price ?? 0.0),
                rating: "4.5"
            )
        }
        if cellTypes.count >= 3 {
            cellTypes[2] = .items(.init(itemsList: items))
        }
        DispatchQueue.main.async {
            self.delegate?.reloadTableView()
        }
    }
    
    func selectCategory(category: String) {
        if category == "All" {
            filteredProducts = allProducts
        } else if let subcategories = categoryMap[category] {
            filteredProducts = allProducts.filter { product in
                guard let productCategory = product.category?.lowercased() else { return false }
                return subcategories.contains(where: { productCategory.contains($0) })
            }
        } else {
            filteredProducts = []
        }
        updateItemsCell()
    }
    
    func addToCart(item: CategoryItemsCollectionViewCell.Item) {
        let cartItem = CartProductTableViewCell.Item(
            id: item.id,
            image: item.image,
            name: item.productName,
            price: item.price
        )
        CartManager.shared.addItem(cartItem)
    }
    
}
