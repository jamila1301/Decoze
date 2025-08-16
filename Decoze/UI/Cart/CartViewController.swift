//
//  CartViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit

final class CartViewController: UIViewController {
    
    private let centerLabel: UILabel = {
        let v = UILabel()
        v.text = "Your cart is empty"
        v.textColor = .yellowPrimary
        v.font = .systemFont(ofSize: 20, weight: .bold)
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "My Cart"
        setupUI()
        setupNavigationBarLeftButton()
    }
    
    private func setupNavigationBarLeftButton() {
        let leftButton = UIBarButtonItem(image: .arrowLeft, style: .done, target: self, action: #selector(didTapLeftButton))
        navigationItem.setLeftBarButton(leftButton, animated: true)
    }
    
    private func setupUI() {
        view.addSubview(centerLabel)
        
        centerLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
    
    @objc private func didTapLeftButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
