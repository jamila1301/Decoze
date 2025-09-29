//
//  NetworkError.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 28.09.25.
//

import Foundation

struct NetworkError: Decodable, Error {
    let error: CustomError
    
    struct CustomError: Decodable {
        let message: String
    }
}
