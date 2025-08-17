//
//  HomeCategoryCollectionViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 16.08.25.
//

import UIKit

final class HomeCategoryCollectionViewCell: UICollectionViewCell {
    
    private let categoryImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let categoryLabel: UILabel = {
        let v = UILabel()
        v.textColor = .white
        v.font = .systemFont(ofSize: 10)
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 10
        v.alignment = .center
        return v
    }()
    
    private let categoryView: UIView = {
        let v = UIView()
        v.backgroundColor = .clear
        v.layer.cornerRadius = 8
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor(named: "lightGrayBorderColor")?.cgColor
        return v
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        contentView.addSubview(categoryView)
        
        [categoryImageView, categoryLabel].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        categoryView.addSubview(mainStackView)
        
        mainStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(10)
        }
        
        categoryView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

extension HomeCategoryCollectionViewCell {
    struct Item {
        let image: UIImage
        let title: String
    }
    
    func configure(item: Item) {
        self.categoryImageView.image = item.image
        self.categoryLabel.text = item.title
    }
}
