//
//  CartViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit

final class CartViewController: UIViewController {
    
    private let vm = CartViewModel()
    
    private let centerLabel: UILabel = {
        let v = UILabel()
        v.text = "Your cart is empty"
        v.textColor = .yellowPrimary
        v.font = .systemFont(ofSize: 20, weight: .bold)
        return v
    }()
    
    private lazy var tableView: UITableView = {
        let v = UITableView()
        v.backgroundColor = .screenBackground
        v.delegate = self
        v.dataSource = self
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.register(CartProductTableViewCell.self, forCellReuseIdentifier: CartProductTableViewCell.identifier)
        v.register(CategorySeparateTableViewCell.self, forCellReuseIdentifier: CategorySeparateTableViewCell.identifier)
        v.isHidden = true
        return v
    }()
    
    private let summaryView: UIView = {
        let v = UIView()
        v.backgroundColor = .screenBackground
        v.isHidden = true
        return v
    }()
    
    private let separatorLine1: UIView = {
        let v = UIView()
        v.backgroundColor = .lightGray
        return v
    }()
    
    private let subtotalLabel: UILabel = {
        let v = UILabel()
        v.text = "Subtotal"
        v.textColor = .white
        v.font = .systemFont(ofSize: 16, weight: .medium)
        return v
    }()
    
    private let subtotalPriceLabel: UILabel = {
        let v = UILabel()
        v.textColor = .white
        v.font = .systemFont(ofSize: 16, weight: .medium)
        return v
    }()
    
    private let taxLabel: UILabel = {
        let v = UILabel()
        v.text = "Tax and Fees"
        v.textColor = .white
        v.font = .systemFont(ofSize: 16, weight: .medium)
        return v
    }()
    
    private let taxPriceLabel: UILabel = {
        let v = UILabel()
        v.textColor = .white
        v.text = "$25.00"
        v.font = .systemFont(ofSize: 16, weight: .medium)
        return v
    }()
    
    private let deliveryLabel: UILabel = {
        let v = UILabel()
        v.text = "Delivery"
        v.textColor = .white
        v.font = .systemFont(ofSize: 16, weight: .medium)
        return v
    }()
    
    private let deliveryPriceLabel: UILabel = {
        let v = UILabel()
        v.textColor = .white
        v.text = "$100.00"
        v.font = .systemFont(ofSize: 16, weight: .medium)
        return v
    }()
    
    private let separatorLine: UIView = {
        let v = UIView()
        v.backgroundColor = .lightGray
        return v
    }()
    
    private let totalLabel: UILabel = {
        let v = UILabel()
        v.text = "Total"
        v.textColor = .white
        v.font = .systemFont(ofSize: 18, weight: .bold)
        return v
    }()
    
    private let totalPriceLabel: UILabel = {
        let v = UILabel()
        v.textColor = .yellowPrimary
        v.font = .systemFont(ofSize: 18, weight: .bold)
        return v
    }()
    
    private lazy var checkoutButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Check Out", for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        v.setTitleColor(.black, for: .normal)
        v.backgroundColor = .yellowPrimary
        v.layer.cornerRadius = 25
        v.addTarget(self, action: #selector(didTapCheckout), for: .touchUpInside)
        return v
    }()
    
    private let summaryStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 12
        return v
    }()
    
    private let subtotalStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.distribution = .equalSpacing
        v.spacing = 12
        return v
    }()
    
    private let taxStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.distribution = .equalSpacing
        v.spacing = 12
        return v
    }()
    
    private let deliveryStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.distribution = .equalSpacing
        v.spacing = 12
        return v
    }()
    
    private let totalStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.distribution = .equalSpacing
        v.spacing = 12
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        vm.delegate = self
        title = "My Cart"
        view.backgroundColor = .screenBackground
        setupUI()
    }
    
    private func setupUI() {
        [centerLabel, tableView, summaryView].forEach { v in
            view.addSubview(v)
        }
        
        [summaryStackView, checkoutButton].forEach { v in
            summaryView.addSubview(v)
        }
        
        [subtotalLabel, subtotalPriceLabel].forEach { v in
            subtotalStackView.addArrangedSubview(v)
        }
        
        [taxLabel, taxPriceLabel].forEach { v in
            taxStackView.addArrangedSubview(v)
        }
        
        [deliveryLabel, deliveryPriceLabel].forEach { v in
            deliveryStackView.addArrangedSubview(v)
        }
        
        [totalLabel, totalPriceLabel].forEach { v in
            totalStackView.addArrangedSubview(v)
        }
        
        [separatorLine1, subtotalStackView, taxStackView, deliveryStackView, separatorLine, totalStackView].forEach { v in
            summaryStackView.addArrangedSubview(v)
        }
        
        summaryStackView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalToSuperview()
        }
        
        separatorLine.snp.makeConstraints { make in
            make.height.equalTo(1)
        }
        
        separatorLine1.snp.makeConstraints { make in
            make.height.equalTo(1)
        }
        
        checkoutButton.snp.makeConstraints { make in
            make.horizontalEdges.bottom.equalToSuperview()
            make.height.equalTo(50)
        }
        
        centerLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        
        tableView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.bottom.equalTo(summaryView.snp.top).offset(-16)
        }
        
        summaryView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(24)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(16)
            make.height.equalTo(200)
        }
    }
    
    @objc private func didTapCheckout() {}
}

extension CartViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return vm.cellTypes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellType = vm.cellTypes[indexPath.row]
        
        switch cellType {
        case .category(let item, let count):
            if let cell = tableView.dequeueReusableCell(withIdentifier: CartProductTableViewCell.identifier, for: indexPath) as? CartProductTableViewCell {
                cell.configure(item: item, initialCount: count)
                cell.onCountChange = { [weak self] newCount in
                    self?.vm.updateItemCount(for: item.id, count: newCount)
                }
                
                return cell
            }
        }
        return UITableViewCell()
    }
}

extension CartViewController: CartViewModelDelegate {
    func reloadTableView() {
        tableView.reloadData()
    }
    
    func updateTotals(subtotal: Double, total: Double) {
        subtotalPriceLabel.text = String(format: "$%.2f", subtotal)
        totalPriceLabel.text = String(format: "$%.2f", total)
    }
    
    func toggleEmptyState(isEmpty: Bool) {
        centerLabel.isHidden = !isEmpty
        tableView.isHidden = isEmpty
        summaryView.isHidden = isEmpty
    }
}
