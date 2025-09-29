//
//  APIService.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 28.09.25.
//

protocol APIService {
    func fetchProducts(limit: Int) async throws -> ProductsModel
}

final class URLSessionAdapter: APIService {
    
    private let router = Router<ProductsEndPoint>()
    
    func fetchProducts(limit: Int) async throws -> ProductsModel {
        return try await router.request(.fetchProducts(limit: limit))
    }
}
