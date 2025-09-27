//
//  CartProductTableViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 16.09.25.
//

import UIKit

final class CartProductTableViewCell: UITableViewCell {
    
    var onCountChange: ((Int) -> ())? = nil
        
    private var count: Int = 1 {
        didSet {
            countLabel.text = "\(count)"
        }
    }
    
    private let productImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFill
        v.clipsToBounds = true
        v.layer.cornerRadius = 6
        return v
    }()
    
    private let productNameLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 14, weight: .medium)
        v.textColor = .yellowPrimary
        v.numberOfLines = .zero
        return v
    }()
    
    private let productPriceLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 14, weight: .medium)
        v.textColor = .white
        return v
    }()
    
    private lazy var minusButton: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.removeButton, for: .normal)
        v.isUserInteractionEnabled = true
        v.addTarget(self, action: #selector(didTapMinusButton), for: .touchUpInside)
        return v
    }()
    
    private lazy var plusButton: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.addButton, for: .normal)
        v.isUserInteractionEnabled = true
        v.addTarget(self, action: #selector(didTapPlusButton), for: .touchUpInside)
        return v
    }()
    
    private let countLabel: UILabel = {
        let v = UILabel()
        v.textColor = .white
        v.font = .systemFont(ofSize: 16, weight: .medium)
        v.text = "1"
        return v
    }()
    
    private let labelsStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 2
        return v
    }()
    
    private let countStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 4
        return v
    }()
    
    private let rightContainer: UIView = {
        let v = UIView()
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 21
        return v
    }()
    
    private let mainView: UIView = {
        let v = UIView()
        v.layer.cornerRadius = 6
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor(named: "lightGrayBorderColor")?.cgColor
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
        contentView.addSubview(mainView)
        
        [productNameLabel, productPriceLabel].forEach { v in
            labelsStackView.addArrangedSubview(v)
        }
        
        [minusButton, countLabel, plusButton].forEach { v in
            countStackView.addArrangedSubview(v)
        }
        
        [labelsStackView, countStackView].forEach { v in
            rightContainer.addSubview(v)
        }
        
        [productImageView, rightContainer].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        mainView.addSubview(mainStackView)
        
        mainView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalTo(contentView.safeAreaLayoutGuide)
            make.bottom.equalToSuperview().inset(12)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(10)
        }
        
        productImageView.snp.makeConstraints { make in
            make.width.equalTo(113)
            make.height.equalTo(97)
        }
        
        minusButton.snp.makeConstraints { make in
            make.size.equalTo(16)
        }
        
        plusButton.snp.makeConstraints { make in
            make.size.equalTo(16)
        }
        
        labelsStackView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalToSuperview()
        }
        
        countStackView.snp.makeConstraints { make in
            make.trailing.bottom.equalToSuperview()
        }
    }
    
    @objc private func didTapMinusButton() {
        if count > 1 {
            count -= 1
            onCountChange?(count)
        }
    }
    
    @objc private func didTapPlusButton() {
        count += 1
        onCountChange?(count)
    }
    
}

extension CartProductTableViewCell {
    struct Item {
        let id: String
        let image: String
        let name: String
        let price: String
    }
    
    func configure(item: Item, initialCount: Int) {
        self.productImageView.downloadImage(from: item.image)
        self.productNameLabel.text = item.name
        self.productPriceLabel.text = item.price
        self.count = initialCount
    }
}
