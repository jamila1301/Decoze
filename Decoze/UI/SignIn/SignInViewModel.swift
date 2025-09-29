//
//  SignInViewModel.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 27.09.25.
//

import Foundation

protocol SignInViewModelDelegate: AnyObject {
    func navigateToHome(userId: String)
    func navigateToSignUp()
    func showEmailError()
    func showPasswordError()
    func showMainError()
}

final class SignInViewModel {
    
    weak var delegate: SignInViewModelDelegate?
    private let manager: CoreUsersDataManager
    private let userDefaultsHelper: UserDefaultsHelper = UserDefaultsHelperImpl()
    
    init(manager: CoreUsersDataManager = CoreUsersDataManager()) {
        self.manager = manager
    }
    
    func didTapSignUp() {
        delegate?.navigateToSignUp()
    }
    
    func didTapSignIn(email: String?, password: String?, rememberMe: Bool) {
        var isValid = true
        
        if (email ?? "").isEmpty {
            delegate?.showEmailError()
            isValid = false
        }
        
        if (password ?? "").isEmpty {
            delegate?.showPasswordError()
            isValid = false
        }
        
        guard isValid else { return }
        
        if let user = manager.checkUser(email: email ?? "", password: password ?? "") {
            userDefaultsHelper.save(key: .isSignedIn, value: true)
            userDefaultsHelper.save(key: .userId, value: user.id ?? "")
            
            delegate?.navigateToHome(userId: user.id ?? "")
        } else {
            delegate?.showMainError()
        }
    }
}
