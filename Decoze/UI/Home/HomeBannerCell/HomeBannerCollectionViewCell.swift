//
//  HomeBannerCollectionViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 16.08.25.
//

import UIKit

final class HomeBannerCollectionViewCell: UICollectionViewCell {
    
    private let bannerView: UIView = {
        let v = UIView()
        v.backgroundColor = .bannerView
        v.layer.cornerRadius = 8
        return v
    }()
    
    private let percentLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 25, weight: .bold)
        v.textColor = .yellowPrimary
        return v
    }()
    
    private let productNameLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 12, weight: .medium)
        v.textColor = .white
        return v
    }()
    
    private let productImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let subtitleLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 10, weight: .regular)
        v.textColor = .textLightGray
        return v
    }()
    
    private let bannerLeftStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        return v
    }()
    
    private let bannerRightStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 5
        return v
    }()
    
    private let bannerMainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 32
        v.alignment = .center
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
        
        contentView.addSubview(bannerView)
        
        [percentLabel, productNameLabel].forEach { v in
            bannerLeftStackView.addArrangedSubview(v)
        }
        
        [productImageView, subtitleLabel].forEach { v in
            bannerRightStackView.addArrangedSubview(v)
        }
        
        [bannerLeftStackView, bannerRightStackView].forEach { v in
            bannerMainStackView.addArrangedSubview(v)
        }
        
        bannerView.addSubview(bannerMainStackView)
        
        bannerMainStackView.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(20)
        }
        
        bannerView.snp.makeConstraints { make in
            make.horizontalEdges.equalTo(contentView.safeAreaLayoutGuide)
            make.top.equalTo(contentView.safeAreaLayoutGuide)
        }
    }
}

extension HomeBannerCollectionViewCell {
    struct Item {
        let percentLabel: String
        let productNameLabel: String
        let subtitleLabel: String
        let productImage: UIImage
    }
    
    func configure(item: Item) {
        self.percentLabel.text = item.percentLabel
        self.productNameLabel.text = item.productNameLabel
        self.subtitleLabel.text = item.subtitleLabel
        self.productImageView.image = item.productImage
    }
}
