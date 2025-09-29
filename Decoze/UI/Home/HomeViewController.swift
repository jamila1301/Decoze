//
//  HomeViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit

final class HomeViewController: UIViewController {
    
    private let vm = HomeViewModel()
    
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
        v.spacing = 20
        v.alignment = .center
        v.distribution = .equalSpacing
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
        vm.delegate = self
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
        return vm.cellTypes.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellType = vm.cellTypes[indexPath.row]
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

extension HomeViewController: HomeViewModelDelegate {
    func reloadTableView() {
        tableView.reloadData()
    }
}
