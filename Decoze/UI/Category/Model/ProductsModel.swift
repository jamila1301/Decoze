//
//  ProductsModel.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 17.08.25.
//

import Foundation

struct ProductsModel: Decodable {
    let success: Bool?
    let count: Int?
    let data: [Product]?
}

struct Product: Decodable {
    let id: String?
    let name: String?
    let category: String?
    let description: String?
    let price: Double?
    let image_path: String?
}
