//
//  HomeViewModel.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 27.09.25.
//

import Foundation

protocol HomeViewModelDelegate: AnyObject {
    func reloadTableView()
}

enum HomeCellType {
    case banner(HomeBannerTableViewCell.Item)
    case category(HomeCategoryTableViewCell.Item)
    case topSelling(HomeTopSellingTableViewCell.Item)
    case collections
    case outdoor(HomeOutdoorCollectionTableViewCell.Item)
}

final class HomeViewModel {
    
    weak var delegate: HomeViewModelDelegate?
    
    private(set) var cellTypes: [HomeCellType] = []
    
    init() {
        setupData()
    }
    
    private func setupData() {
        cellTypes = [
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
        delegate?.reloadTableView()
    }
    
}
