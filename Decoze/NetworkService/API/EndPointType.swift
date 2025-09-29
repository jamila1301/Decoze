//
//  EndPointType.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 28.09.25.
//

import Foundation

protocol EndPointType {
    var baseUrl: URL { get }
    var path: String { get }
    var httpMethod: HTTPMethod { get }
    var task: HTTPTask { get }
    var headers: [String: String]? { get }
}

extension EndPointType {
    var baseUrl: URL {
        return URL(string: "https://furniture-api.fly.dev/v1/")!
    }
}

enum HTTPTask {
    case plainRequest
    case requestWithURL(params: [String: Any]?)
    case requestWithBody(params: [String: Any]?)
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}
