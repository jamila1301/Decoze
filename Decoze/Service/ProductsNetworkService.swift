//
//  ProductsNetworkService.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import UIKit

final class ProductsNetworkService {
    
    static let shared = ProductsNetworkService()
    
    func fetchProducts(completion: @escaping (Result<ProductsModel, Error>) -> ()) {
        let request = buildRequest(urlString: "https://furniture-api.fly.dev/v1/products?limit=100")
        buildTask(request: request, completion: completion)
    }
    
    private func buildRequest(urlString: String) -> URLRequest {
        guard let url = URL(string: urlString) else {
            fatalError("URL is not correct")
        }
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "GET"
        return urlRequest
    }
    
    private func buildTask(request: URLRequest, completion: @escaping (Result<ProductsModel, Error>) -> ()) {
        let task = URLSession.shared.dataTask(with: request) { data, request, error in
            if let error {
                completion(.failure(error))
                return
            }
            
            if let data {
                do {
                    let model = try JSONDecoder().decode(ProductsModel.self, from: data)
                    completion(.success(model))
                }
                catch {
                    completion(.failure(error))
                }
            }
        }
        task.resume()
    }
    
}
