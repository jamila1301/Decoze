//
//  CategoryViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit

final class CategoryViewController: UIViewController {
    
    private let vm = CategoryViewModel()
    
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
        vm.delegate = self
        title = "Categories"
        view.backgroundColor = .screenBackground
        setupUI()
        vm.fetchAllProducts()
    }
    
    private func setupUI() {
        view.addSubview(tableView)
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(36)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(20)
        }
    }
    
}

extension CategoryViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return vm.cellTypes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellType = vm.cellTypes[indexPath.row]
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
        case .items(let model):
            if let cell = tableView.dequeueReusableCell(withIdentifier: CategoryItemsTableViewCell.identifier, for: indexPath) as? CategoryItemsTableViewCell {
                cell.configure(item: model)
                cell.collectionViewDelegate = self
                return cell
            }
        }
        return UITableViewCell()
    }
}

extension CategoryViewController: CategoryCategoriesTableViewCellDelegate {
    func didSelectCategory(category: String, indexPath: IndexPath) {
        vm.selectCategory(category: category)
    }
}

extension CategoryViewController: CategoryItemsTableViewCellDelegate {
    func didTapAddToCart(item: CategoryItemsCollectionViewCell.Item) {
        vm.addToCart(item: item)
    }
}

extension CategoryViewController: CategoryViewModelDelegate {
    func reloadTableView() {
        tableView.reloadData()
    }
}
