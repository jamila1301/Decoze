//
//  HomeCategoryTableViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 16.08.25.
//

import UIKit

final class HomeCategoryTableViewCell: UITableViewCell {
    
    private var categoryList: [HomeCategoryCollectionViewCell.Item] = []
    
    private lazy var collectionView: UICollectionView = {
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = .init(width: 70, height: 75)
        layout.minimumInteritemSpacing = 23
        
        let v = UICollectionView(frame: .zero, collectionViewLayout: layout)
        v.backgroundColor = .screenBackground
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.delegate = self
        v.dataSource = self
        v.register(HomeCategoryCollectionViewCell.self, forCellWithReuseIdentifier: HomeCategoryCollectionViewCell.identifier)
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
            make.height.equalTo(123)
        }
    }
}

extension HomeCategoryTableViewCell {
    struct Item {
        let categoryList: [HomeCategoryCollectionViewCell.Item]
    }
    
    func configure(item: Item) {
        self.categoryList = item.categoryList
        self.collectionView.reloadData()
    }
}

extension HomeCategoryTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categoryList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HomeCategoryCollectionViewCell.identifier, for: indexPath) as? HomeCategoryCollectionViewCell {
            cell.configure(item: categoryList[indexPath.row])
            return cell
        }
        return UICollectionViewCell()
    }
}
