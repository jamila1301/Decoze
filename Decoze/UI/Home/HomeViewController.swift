//
//  HomeViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit

enum HomeCellType {
    case banner(HomeBannerTableViewCell.Item)
    case category(HomeCategoryTableViewCell.Item)
    case topSelling(HomeTopSellingTableViewCell.Item)
    case collections
    case outdoor(HomeOutdoorCollectionTableViewCell.Item)
}

final class HomeViewController: UIViewController {
    
    private let cellTypes: [HomeCellType] = [
        .banner(.init(bannerList: [
            .init(percentLabel: "25% off", productNameLabel: "Monsoon Arrival", subtitleLabel: "25% Off Every Order + No Cost EMI!", productImage: .homeBanner),
            .init(percentLabel: "50% off", productNameLabel: "Nightstand", subtitleLabel: "50% Off Every Order + No Cost EMI!", productImage: .homeBanner)
        ])),
        .category(.init(categoryList: [
            .init(image: .bedroom, title: "Bedroom"),
            .init(image: .living, title: "Living"),
            .init(image: .bath, title: "Bath"),
            .init(image: .dinning, title: "Dinning"),
            .init(image: .kitchen, title: "Kitchen")
        ])),
        .topSelling(.init(title: "Top Selling", topSellingList: [
            .init(image: .product1, title: "Customer Choice", productName: "Modern Velvet Armchair", price: "237.00", rating: "4.8"),
            .init(image: .product2, title: "Customer Choice", productName: "Modern Velvet Armchair", price: "237.00", rating: "4.8"),
            .init(image: .product3, title: "Customer Choice", productName: "Green Pillow Cover", price: "167.00", rating: "4.7")
        ])),
        .collections,
        .outdoor(.init(title: "Outdoor Collection", outdoorList: [
            .init(image: .product3, title: "Chair", productName: "Vintage Modern Light Retro Chair", price: "537.00", rating: "4.7"),
            .init(image: .product4, title: "Lighting", productName: "Antique Lamp Outdoor", price: "167.00", rating: "4.8"),
            .init(image: .product1, title: "Vases", productName: "Wooden Flower Vase", price: "367.00", rating: "4.8")
        ]))
    ]
    
    private let logoImageView: UIImageView = {
        let v = UIImageView()
        v.image = .onboardingLogo
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let logoNameImageView: UIImageView = {
        let v = UIImageView()
        v.image = .decozeLogo
        v.contentMode = .scaleAspectFit
        return v
    }()
    
    private let searchButton: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.search, for: .normal)
        return v
    }()
    
    private let heartButton: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.heart, for: .normal)
        return v
    }()
    
    private let leftStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 12
        return v
    }()
    
    private let rightStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 10
        return v
    }()
    
    private let topStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 155
        return v
    }()
    
    private lazy var tableView: UITableView = {
        let v = UITableView()
        v.backgroundColor = .screenBackground
        v.showsHorizontalScrollIndicator = false
        v.showsVerticalScrollIndicator = false
        v.delegate = self
        v.dataSource = self
        v.register(HomeBannerTableViewCell.self, forCellReuseIdentifier: HomeBannerTableViewCell.identifier)
        v.register(HomeCategoryTableViewCell.self, forCellReuseIdentifier: HomeCategoryTableViewCell.identifier)
        v.register(HomeTopSellingTableViewCell.self, forCellReuseIdentifier: HomeTopSellingTableViewCell.identifier)
        v.register(HomeCollectionsTableViewCell.self, forCellReuseIdentifier: HomeCollectionsTableViewCell.identifier)
        v.register(HomeOutdoorCollectionTableViewCell.self, forCellReuseIdentifier: HomeOutdoorCollectionTableViewCell.identifier)
        return v
    }()
        
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    private func setupUI() {
        view.backgroundColor = .screenBackground
        
        view.addSubview(topStackView)
        view.addSubview(tableView)
        
        [leftStackView, rightStackView].forEach { v in
            topStackView.addArrangedSubview(v)
        }
        
        [logoImageView, logoNameImageView].forEach { v in
            leftStackView.addArrangedSubview(v)
        }
        
        [searchButton, heartButton].forEach { v in
            rightStackView.addArrangedSubview(v)
        }
        
        topStackView.snp.makeConstraints { make in
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.top.equalTo(view.safeAreaLayoutGuide).offset(20)
        }
        
        logoImageView.snp.makeConstraints { make in
            make.width.equalTo(27)
            make.height.equalTo(30)
        }
        
        logoNameImageView.snp.makeConstraints { make in
            make.width.equalTo(130)
            make.height.equalTo(24)
        }
        
        searchButton.snp.makeConstraints { make in
            make.size.equalTo(24)
        }
        
        heartButton.snp.makeConstraints { make in
            make.size.equalTo(24)
        }
        
        tableView.snp.makeConstraints { make in
            make.top.equalTo(topStackView.snp.bottom).offset(36)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(20)
        }
    }
}

extension HomeViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return cellTypes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellType = cellTypes[indexPath.row]
        switch cellType {
        case .banner(let model):
            if let cell = tableView.dequeueReusableCell(withIdentifier: HomeBannerTableViewCell.identifier, for: indexPath) as? HomeBannerTableViewCell {
                cell.configure(item: model)
                return cell
            }
            return UITableViewCell()
        case .category(let model):
            if let cell = tableView.dequeueReusableCell(withIdentifier: HomeCategoryTableViewCell.identifier, for: indexPath) as? HomeCategoryTableViewCell {
                cell.configure(item: model)
                return cell
            }
            return UITableViewCell()
        case .topSelling(let model):
            if let cell = tableView.dequeueReusableCell(withIdentifier: HomeTopSellingTableViewCell.identifier, for: indexPath) as? HomeTopSellingTableViewCell {
                cell.configure(item: model)
                return cell
            }
            return UITableViewCell()
        case .collections:
            if let cell = tableView.dequeueReusableCell(withIdentifier: HomeCollectionsTableViewCell.identifier, for: indexPath) as? HomeCollectionsTableViewCell {
                return cell
            }
            return UITableViewCell()
        case .outdoor(let model):
            if let cell = tableView.dequeueReusableCell(withIdentifier: HomeOutdoorCollectionTableViewCell.identifier, for: indexPath) as? HomeOutdoorCollectionTableViewCell {
                cell.configure(item: model)
                return cell
            }
            return UITableViewCell()
        }
    }
}
