//
//  CategoryViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit

enum CategoryCellType {
    case category(CategoryCategoriesTableViewCell.Item)
    case separate
    case items(CategoryItemsTableViewCell.Item)
}

final class CategoryViewController: UIViewController {
    
    private var allProducts: [Product] = []
    private var filteredProducts: [Product] = []
    
    private var cellTypes: [CategoryCellType] = [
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
    
    private let categoryMap: [String: [String]] = [
        "Bedroom": ["matress", "wardrove"],
        "Bath": ["vanitory", "mirror"],
        "Living Room": ["sofa", "lamp", "tv table", "desk"],
        "Kitchen": ["kitchen", "stool", "garden"],
        "Dining": ["table", "chair"]
    ]
    
    private lazy var tableView: UITableView = {
        let v = UITableView()
        v.backgroundColor = .screenBackground
        v.delegate = self
        v.dataSource = self
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.register(CategoryCategoriesTableViewCell.self, forCellReuseIdentifier: CategoryCategoriesTableViewCell.identifier)
        v.register(CategorySeparateTableViewCell.self, forCellReuseIdentifier: CategorySeparateTableViewCell.identifier)
        v.register(CategoryItemsTableViewCell.self, forCellReuseIdentifier: CategoryItemsTableViewCell.identifier)
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Categories"
        view.backgroundColor = .screenBackground
        setupUI()
        setupNavigationBarLeftButton()
        fetchAllProducts()
    }
    
    private func setupNavigationBarLeftButton() {
        let leftButton = UIBarButtonItem(image: .arrowLeft, style: .done, target: self, action: #selector(didTapLeftButton))
        leftButton.tintColor = .screenBackground
        navigationItem.setLeftBarButton(leftButton, animated: true)
    }
    
    private func setupUI() {
        view.addSubview(tableView)
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(36)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(20)
        }
    }
    
    private func fetchAllProducts() {
        ProductsNetworkService.shared.fetchProducts { result in
            switch result {
            case .success(let model):
                if let products = model.data {
                    self.allProducts = products
                    self.filteredProducts = products
                }
            case .failure(let error):
                print(error)
            }
            DispatchQueue.main.async {
                self.tableView.reloadData()
            }
        }
    }
    
    @objc private func didTapLeftButton() {
        self.navigationController?.popViewController(animated: true)
    }
}

extension CategoryViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cellTypes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellType = cellTypes[indexPath.row]
        switch cellType {
        case .category(let model):
            if let cell = tableView.dequeueReusableCell(withIdentifier: CategoryCategoriesTableViewCell.identifier, for: indexPath) as? CategoryCategoriesTableViewCell {
                cell.configure(item: model)
                cell.delegate = self
                return cell
            }
        case .separate:
            if let cell = tableView.dequeueReusableCell(withIdentifier: CategorySeparateTableViewCell.identifier, for: indexPath) as? CategorySeparateTableViewCell {
                return cell
            }
        case .items:
            if let cell = tableView.dequeueReusableCell(withIdentifier: CategoryItemsTableViewCell.identifier, for: indexPath) as? CategoryItemsTableViewCell {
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
                cell.configure(item: .init(itemsList: items))
                cell.collectionViewDelegate = self
                return cell
            }
        }
        return UITableViewCell()
    }
}

extension CategoryViewController: CategoryCategoriesTableViewCellDelegate {
    func didSelectCategory(category: String, indexPath: IndexPath) {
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
        tableView.reloadData()
    }
}

extension CategoryViewController: CategoryItemsTableViewCellDelegate {
    func didTapAddToCart(item: CategoryItemsCollectionViewCell.Item) {
        let cartItem = CartProductTableViewCell.Item(
            id: item.id,
            image: item.image,
            name: item.productName,
            price: item.price
        )
        CartManager.shared.addItem(cartItem)
    }
}
