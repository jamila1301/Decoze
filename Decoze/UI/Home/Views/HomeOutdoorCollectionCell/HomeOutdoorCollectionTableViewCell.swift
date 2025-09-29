//
//  HomeOutdoorCollectionTableViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import UIKit

final class HomeOutdoorCollectionTableViewCell: UITableViewCell {
    
    private var outdoorList: [HomeTopSellingCollectionViewCell.Item] = []
    
    private let titleLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 16, weight: .medium)
        v.textColor = .white
        return v
    }()
    
    private lazy var collectionView: UICollectionView = {
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = .init(width: 143, height: 270)
        layout.minimumInteritemSpacing = 12
        
        let v = UICollectionView(frame: .zero, collectionViewLayout: layout)
        v.backgroundColor = .screenBackground
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.delegate = self
        v.dataSource = self
        v.register(HomeTopSellingCollectionViewCell.self, forCellWithReuseIdentifier: HomeTopSellingCollectionViewCell.identifier)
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
        
        [titleLabel, collectionView].forEach { v in
            contentView.addSubview(v)
        }
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(24)
            make.horizontalEdges.equalToSuperview()
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(24)
            make.horizontalEdges.equalToSuperview()
            make.bottom.equalToSuperview()
            make.height.equalTo(270)
        }
    }
}

extension HomeOutdoorCollectionTableViewCell {
    struct Item {
        let title: String
        let outdoorList: [HomeTopSellingCollectionViewCell.Item]
    }
    
    func configure(item: Item) {
        self.titleLabel.text = item.title
        self.outdoorList = item.outdoorList
        self.collectionView.reloadData()
    }
}

extension HomeOutdoorCollectionTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return outdoorList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HomeTopSellingCollectionViewCell.identifier, for: indexPath) as? HomeTopSellingCollectionViewCell {
            cell.configure(item: outdoorList[indexPath.row])
            return cell
        }
        return UICollectionViewCell()
    }
}
