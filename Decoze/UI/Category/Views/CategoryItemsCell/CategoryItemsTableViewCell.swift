//
//  CategoryItemsTableViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import UIKit

protocol CategoryItemsTableViewCellDelegate: AnyObject {
    func didTapAddToCart(item: CategoryItemsCollectionViewCell.Item)
}

final class CategoryItemsTableViewCell: UITableViewCell {
    
    weak var collectionViewDelegate: CategoryItemsTableViewCellDelegate?
    
    private var itemsList: [CategoryItemsCollectionViewCell.Item] = []
    
    private lazy var collectionView: UICollectionView = {
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.itemSize = .init(width: UIScreen.main.bounds.width / 2 - 27, height: 270)
        layout.minimumInteritemSpacing = 6
        layout.minimumLineSpacing = 24
        
        let v = UICollectionView(frame: .zero, collectionViewLayout: layout)
        v.backgroundColor = .screenBackground
        v.isScrollEnabled = false
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.delegate = self
        v.dataSource = self
        v.register(CategoryItemsCollectionViewCell.self, forCellWithReuseIdentifier: CategoryItemsCollectionViewCell.identifier)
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
            make.top.equalToSuperview().offset(48)
            make.horizontalEdges.equalToSuperview()
            make.bottom.equalToSuperview()
            make.height.equalTo(0)
        }
    }
}

extension CategoryItemsTableViewCell {
    struct Item {
        let itemsList: [CategoryItemsCollectionViewCell.Item]
    }
    func configure(item: Item) {
        self.itemsList = item.itemsList
        self.collectionView.reloadData()
        collectionView.layoutIfNeeded()
        
        let height = collectionView.collectionViewLayout.collectionViewContentSize.height
        collectionView.snp.updateConstraints { make in
            make.height.equalTo(height)
        }
    }
}

extension CategoryItemsTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return itemsList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CategoryItemsCollectionViewCell.identifier, for: indexPath) as? CategoryItemsCollectionViewCell {
            cell.configure(item: itemsList[indexPath.row])
            cell.delegate = self
            return cell
        }
        return UICollectionViewCell()
    }
}

extension CategoryItemsTableViewCell: CategoryItemsCollectionViewCellDelegate {
    func didTapAddToCart(item: CategoryItemsCollectionViewCell.Item) {
        collectionViewDelegate?.didTapAddToCart(item: item)
    }
}
