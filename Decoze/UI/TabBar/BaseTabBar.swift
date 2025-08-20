//
//  BaseTabBar.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit

final class BaseTabBar: UITabBarController {
    
    var userId: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    private func setupUI() {
        view.backgroundColor = .screenBackground
        
        let navAppearance = UINavigationBarAppearance()
        navAppearance.configureWithOpaqueBackground()
        navAppearance.backgroundColor = .screenBackground
        navAppearance.titleTextAttributes = [
            .foregroundColor: UIColor.white
        ]
        
        UINavigationBar.appearance().standardAppearance = navAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navAppearance
        
        let tabAppearance = UITabBarAppearance()
        tabAppearance.configureWithOpaqueBackground()
        tabAppearance.backgroundColor = .screenBackground
        tabAppearance.stackedLayoutAppearance.selected.iconColor = .yellowPrimary
        tabAppearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.yellowPrimary]
        tabAppearance.stackedLayoutAppearance.normal.iconColor = .lightGrayBorder
        tabAppearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.lightGrayBorder]
        
        UITabBar.appearance().standardAppearance = tabAppearance
        UITabBar.appearance().scrollEdgeAppearance = tabAppearance
        
        let homeVC = HomeViewController()
        let homeNavVC = UINavigationController(rootViewController: homeVC)
        homeNavVC.tabBarItem = UITabBarItem(
            title: "Home",
            image: .home,
            selectedImage: .homeFill
        )
        
        let categoryVC = CategoryViewController()
        let categoryNavVC = UINavigationController(rootViewController: categoryVC)
        categoryNavVC.tabBarItem = UITabBarItem(
            title: "Category",
            image: .category,
            selectedImage: .categoryFill
        )
        
        let cartVC = CartViewController()
        let cartNavVC = UINavigationController(rootViewController: cartVC)
        cartNavVC.tabBarItem = UITabBarItem(
            title: "Cart",
            image: .cart,
            selectedImage: .cartFill
        )
        
        let profileVC = ProfileViewController()
        let profileNavVC = UINavigationController(rootViewController: profileVC)
        profileNavVC.tabBarItem = UITabBarItem(
            title: "Profile",
            image: .profile,
            selectedImage: .profileFill
        )
        
        setViewControllers([homeNavVC, categoryNavVC, cartNavVC, profileNavVC], animated: false)
    }
    
}

