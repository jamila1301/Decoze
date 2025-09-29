//
//  ProductsEndPoint.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 28.09.25.
//

enum ProductsEndPoint {
    case fetchProducts(limit: Int)
}

extension ProductsEndPoint: EndPointType {
    var path: String {
        switch self {
        case .fetchProducts:
            return "products"
        }
    }
    
    var httpMethod: HTTPMethod {
        switch self {
        case .fetchProducts:
            return .get
        }
    }
    
    var task: HTTPTask {
        switch self {
        case .fetchProducts(let limit):
            return .requestWithURL(params: ["limit": limit])
        }
    }
    
    var headers: [String : String]? {
        ["Content-Type": "application/json"]
    }
}
