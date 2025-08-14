//
//  CoreUsersDataManager.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit
import CoreData

final class CoreUsersDataManager {
    
    private let context: NSManagedObjectContext
    private let appDelegate: AppDelegate
    
    init() {
        self.appDelegate = (UIApplication.shared.delegate as! AppDelegate)
        self.context = appDelegate.persistentContainer.viewContext
    }
    
    func addUser(email: String, password: String) {
        let user = User(context: context)
        user.email = email
        user.password = password
        user.id = UUID().uuidString
        appDelegate.saveContext()
    }
    
    func checkUser(email: String, password: String) -> User? {
        do {
            let users = try context.fetch(User.fetchRequest())
            let foundedUser = users.first { user in
                if user.email == email && user.password == password {
                    return true
                }
                return false
            }
            return foundedUser
        } catch {
            return nil
        }
    }
    
    func checkUserWithEmail(email: String) -> User? {
        do {
            let users = try context.fetch(User.fetchRequest())
            let foundedUser = users.first { user in
                if user.email == email {
                    return true
                }
                return false
            }
            return foundedUser
        } catch {
            return nil
        }
    }
    
}
