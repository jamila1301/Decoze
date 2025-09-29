//
//  UserDefaultsHelper.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 27.09.25.
//

import Foundation

enum UserDefaultKey: String {
    case isSignedIn
    case userId
}

protocol UserDefaultsHelper {
    func save(key: UserDefaultKey, value: String)
    func save(key: UserDefaultKey, value: Bool)
    func get(key: UserDefaultKey) -> String
    func get(key: UserDefaultKey) -> Bool
}

final class UserDefaultsHelperImpl: UserDefaultsHelper {
    private let userDefault: UserDefaults = UserDefaults.standard
        
    func save(key: UserDefaultKey, value: String) {
        userDefault.set(value, forKey: key.rawValue)
    }
    
    func save(key: UserDefaultKey, value: Bool) {
        userDefault.set(value, forKey: key.rawValue)
    }
    
    func get(key: UserDefaultKey) -> String {
        userDefault.string(forKey: key.rawValue) ?? ""
    }
    
    func get(key: UserDefaultKey) -> Bool {
        userDefault.bool(forKey: key.rawValue)
    }
}
