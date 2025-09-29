//
//  CategoryCategoriesTableViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import UIKit

protocol CategoryCategoriesTableViewCellDelegate: AnyObject {
    func didSelectCategory(category: String, indexPath: IndexPath)
}

final class CategoryCategoriesTableViewCell: UITableViewCell {
    
    private var selectedIndex: Int = 0
    
    weak var delegate: CategoryCategoriesTableViewCellDelegate?
    
    private var categoryList: [CategoryCategoriesCollectionViewCell.Item] = []
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = .init(width: UIScreen.main.bounds.width / 2 - 32, height: 42)
        layout.minimumInteritemSpacing = 16
        layout.minimumLineSpacing = 16
        
        let v = UICollectionView(frame: .zero, collectionViewLayout: layout)
        v.backgroundColor = .screenBackground
        v.delegate = self
        v.dataSource = self
        v.isScrollEnabled = false
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.register(CategoryCategoriesCollectionViewCell.self, forCellWithReuseIdentifier: CategoryCategoriesCollectionViewCell.identifier)
        return v
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.backgroundColor = .screenBackground
        contentView.addSubview(collectionView)
        
        collectionView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.height.equalTo(206)
        }
    }
}

extension CategoryCategoriesTableViewCell {
    struct Item {
        let categoryList: [CategoryCategoriesCollectionViewCell.Item]
    }
    
    func configure(item: Item) {
        self.categoryList = item.categoryList
        self.collectionView.reloadData()
        self.collectionView.selectItem(at: IndexPath(row: selectedIndex, section: 0), animated: false, scrollPosition: [])
    }
}

extension CategoryCategoriesTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categoryList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CategoryCategoriesCollectionViewCell.identifier, for: indexPath) as? CategoryCategoriesCollectionViewCell {
            cell.configure(item: categoryList[indexPath.row])
            return cell
        }
        return UICollectionViewCell()
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedIndex = indexPath.row
        collectionView.reloadData()
        delegate?.didSelectCategory(category: categoryList[indexPath.row].title, indexPath: indexPath)
    }
}

