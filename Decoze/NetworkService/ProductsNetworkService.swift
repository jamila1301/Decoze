//
//  ProductsNetworkService.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

protocol ProductsNetworkServiceProtocol {
    func fetchProducts(limit: Int) async throws -> ProductsModel
}

final class ProductsNetworkService: ProductsNetworkServiceProtocol {
    
    static let shared = ProductsNetworkService()
    
    private let apiService: APIService = URLSessionAdapter()
    
    func fetchProducts(limit: Int) async throws -> ProductsModel {
        return try await apiService.fetchProducts(limit: limit)
    }
}
