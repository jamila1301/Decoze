//
//  CategoryCategoriesCollectionViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import UIKit

final class CategoryCategoriesCollectionViewCell: UICollectionViewCell {
    
    override var isSelected: Bool {
        didSet {
            if isSelected {
                self.labelView.backgroundColor = .yellowPrimary
                self.centerLabel.textColor = .black
            } else {
                self.labelView.backgroundColor = .clear
                self.centerLabel.textColor = .white
            }
        }
    }
    
    private let centerLabel: UILabel = {
        let v = UILabel()
        v.textColor = .textLightGray
        v.font = .systemFont(ofSize: 16, weight: .medium)
        v.textAlignment = .center
        return v
    }()
    
    private let labelView: UIView = {
        let v = UIView()
        v.backgroundColor = .clear
        v.layer.cornerRadius = 16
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
        contentView.backgroundColor = .screenBackground
        
        contentView.addSubview(labelView)
        labelView.addSubview(centerLabel)
        
        centerLabel.snp.makeConstraints { make in
            make.verticalEdges.equalToSuperview().inset(10)
            make.horizontalEdges.equalToSuperview().inset(36)
        }
        
        labelView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }
}

extension CategoryCategoriesCollectionViewCell {
    struct Item {
        let title: String
    }
    
    func configure(item: Item) {
        self.centerLabel.text = item.title
    }
}
