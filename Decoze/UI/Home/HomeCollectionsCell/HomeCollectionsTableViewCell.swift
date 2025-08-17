//
//  HomeCollectionsTableViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 16.08.25.
//

import UIKit

final class HomeCollectionsTableViewCell: UITableViewCell {
    
    private let titleLabel: UILabel = {
        let v = UILabel()
        v.font = .systemFont(ofSize: 16, weight: .medium)
        v.textColor = .white
        v.text = "Collections"
        return v
    }()
    
    private let discoverImageView: UIImageView = {
        let v = UIImageView()
        v.image = .collection1
        v.contentMode = .scaleAspectFill
        v.clipsToBounds = true
        v.layer.cornerRadius = 8
        return v
    }()
    
    private let furnitureImageView: UIImageView = {
        let v = UIImageView()
        v.image = .collection2
        v.contentMode = .scaleAspectFill
        v.clipsToBounds = true
        v.layer.cornerRadius = 8
        return v
    }()
    
    private let exploreImageView: UIImageView = {
        let v = UIImageView()
        v.image = .collection3
        v.contentMode = .scaleAspectFill
        v.clipsToBounds = true
        v.layer.cornerRadius = 8
        return v
    }()
    
    private let servewaresImageView: UIImageView = {
        let v = UIImageView()
        v.image = .collection4
        v.contentMode = .scaleAspectFill
        v.clipsToBounds = true
        v.layer.cornerRadius = 8
        return v
    }()
    
    private let rightStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 16
        v.distribution = .fillEqually
        return v
    }()
    
    private let bottomStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 16
        v.distribution = .fillEqually
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 16
        return v
    }()
    
    private let discoverLabel: UILabel = {
        let v = UILabel()
        v.text = "Discover New Decorify collection"
        v.font = .systemFont(ofSize: 14, weight: .medium)
        v.textColor = .white
        return v
    }()
    
    private let furnitureLabel: UILabel = {
        let v = UILabel()
        v.text = "Furniture Shop"
        v.font = .systemFont(ofSize: 14, weight: .medium)
        v.textColor = .white
        return v
    }()
    
    private let exploreLabel: UILabel = {
        let v = UILabel()
        v.text = "Explore Décor"
        v.font = .systemFont(ofSize: 14, weight: .medium)
        v.textColor = .white
        return v
    }()
    
    private let servewaresLabel: UILabel = {
        let v = UILabel()
        v.text = "Servewares Shop"
        v.font = .systemFont(ofSize: 14, weight: .medium)
        v.textColor = .white
        return v
    }()
    
    private let discoverView: UIView = {
        let v = UIView()
        return v
    }()
    
    private let furnitureView: UIView = {
        let v = UIView()
        return v
    }()
    
    private let exploreView: UIView = {
        let v = UIView()
        return v
    }()
    
    private let servewaresView: UIView = {
        let v = UIView()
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
        
        [titleLabel, mainStackView].forEach { v in
            contentView.addSubview(v)
        }
        
        [exploreView, servewaresView].forEach { v in
            rightStackView.addArrangedSubview(v)
        }
        
        [furnitureView, rightStackView].forEach { v in
            bottomStackView.addArrangedSubview(v)
        }
        
        [discoverView, bottomStackView].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        [discoverImageView, discoverLabel].forEach { v in
            discoverView.addSubview(v)
        }
        
        [furnitureImageView, furnitureLabel].forEach { v in
            furnitureView.addSubview(v)
        }
        
        [exploreImageView, exploreLabel].forEach { v in
            exploreView.addSubview(v)
        }
        
        [servewaresImageView, servewaresLabel].forEach { v in
            servewaresView.addSubview(v)
        }
        
        discoverView.snp.makeConstraints { make in
            make.height.equalTo(164)
        }
        
        discoverImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        discoverLabel.snp.makeConstraints { make in
            make.left.bottom.equalToSuperview().inset(10)
        }
        
        furnitureView.snp.makeConstraints { make in
            make.height.equalTo(224)
        }
        
        furnitureImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        furnitureLabel.snp.makeConstraints { make in
            make.left.bottom.equalToSuperview().inset(10)
        }
        
        exploreView.snp.makeConstraints { make in
            make.height.equalTo(104)
        }
        
        exploreImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        exploreLabel.snp.makeConstraints { make in
            make.left.bottom.equalToSuperview().inset(10)
        }
        
        servewaresView.snp.makeConstraints { make in
            make.height.equalTo(104)
        }
        
        servewaresImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        servewaresLabel.snp.makeConstraints { make in
            make.left.bottom.equalToSuperview().inset(10)
        }
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(24)
            make.horizontalEdges.equalToSuperview()
        }
        
        mainStackView.snp.makeConstraints { make in
            make.horizontalEdges.equalTo(contentView.safeAreaLayoutGuide)
            make.top.equalTo(titleLabel.snp.bottom).offset(24)
            make.bottom.equalToSuperview()
        }
    }
}
