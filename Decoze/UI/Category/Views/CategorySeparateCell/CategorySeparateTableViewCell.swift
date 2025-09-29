//
//  CategorySeparateTableViewCell.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import UIKit

final class CategorySeparateTableViewCell: UITableViewCell {
    
    private let separateImageView: UIImageView = {
        let v = UIImageView()
        v.image = .separate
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
        
        contentView.addSubview(separateImageView)
        
        separateImageView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(382)
            make.height.equalTo(0)
        }
    }
}
