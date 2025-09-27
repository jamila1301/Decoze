//
//  CategoryItemsCollectionViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import UIKit

protocol CategoryItemsCollectionViewCellDelegate: AnyObject {
    func didTapAddToCart(item: CategoryItemsCollectionViewCell.Item)
}

final class CategoryItemsCollectionViewCell: UICollectionViewCell {
    
    private var isFavorite = false
    weak var delegate: CategoryItemsCollectionViewCellDelegate?
    
    private let productImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFill
        v.clipsToBounds = true
        v.layer.cornerRadius = 6
        return v
    }()
    
    private let titleLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 10)
        v.textColor = .selling
        return v
    }()
    
    private let productNameLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 14, weight: .medium)
        v.textColor = .yellowPrimary
        v.numberOfLines = .zero
        return v
    }()
    
    private let priceLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 14, weight: .medium)
        v.textColor = .white
        return v
    }()
    
    private let starIcon: UIImageView = {
        let v = UIImageView()
        v.image = .star
        return v
    }()
    
    private let ratingLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 10)
        v.textColor = .selling
        return v
    }()
    
    private let ratingStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 3
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 2
        v.alignment = .leading
        return v
    }()
    
    private let mainView: UIView = {
        let v = UIView()
        v.layer.borderWidth = 1
        v.layer.cornerRadius = 8
        v.layer.borderColor = UIColor(named: "lightGrayBorderColor")?.cgColor
        return v
    }()
    
    private lazy var favoriteImageView: UIImageView = {
        let v = UIImageView()
        v.image = .heart3
        v.contentMode = .center
        v.backgroundColor = .white
        v.layer.cornerRadius = 12
        v.clipsToBounds = true
        
        v.isUserInteractionEnabled = true
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(didTapFavorite))
        v.addGestureRecognizer(tapGesture)
        return v
    }()
    
    private lazy var addButton: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.addIcon, for: .normal)
        v.isUserInteractionEnabled = true
        v.addTarget(self, action: #selector(didTapAdd), for: .touchUpInside)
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
        
        contentView.addSubview(mainView)
        
        [productImageView, titleLabel, productNameLabel, priceLabel, ratingStackView].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        [mainStackView, favoriteImageView, addButton].forEach { v in
            mainView.addSubview(v)
        }
        
        [starIcon, ratingLabel].forEach { v in
            ratingStackView.addArrangedSubview(v)
        }
        
        productImageView.snp.makeConstraints { make in
            make.width.equalTo(168)
            make.height.equalTo(144)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(10)
        }
        mainView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        favoriteImageView.snp.makeConstraints { make in
            make.top.equalTo(productImageView.snp.top).offset(10)
            make.trailing.equalTo(productImageView.snp.trailing).inset(10)
            make.size.equalTo(24)
        }
        
        starIcon.snp.makeConstraints { make in
            make.size.equalTo(12)
        }
        
        addButton.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(10)
            make.bottom.equalToSuperview().inset(10)
            make.size.equalTo(20)
        }
    }
    
    @objc private func didTapFavorite() {
        isFavorite.toggle()
        if isFavorite {
            favoriteImageView.image = .heart4
        } else {
            favoriteImageView.image = .heart3
        }
    }
    
    @objc private func didTapAdd() {
        guard let item = currentItem else {
            return
        }
        delegate?.didTapAddToCart(item: item)
    }
    
    private var currentItem: Item?

}

extension CategoryItemsCollectionViewCell {
    struct Item {
        let id: String
        let image: String
        let title: String
        let productName: String
        let price: String
        let rating: String
    }
    
    func configure(item: Item) {
        self.currentItem = item
        self.productImageView.downloadImage(from: item.image)
        self.titleLabel.text = item.title
        self.productNameLabel.text = item.productName
        self.priceLabel.text = item.price
        self.ratingLabel.text = item.rating
    }
}
