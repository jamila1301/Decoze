//
//  SignUpViewModel.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 27.09.25.
//

import Foundation

protocol SignUpViewModelDelegate: AnyObject {
    func navigateToSignIn()
    func showEmailError()
    func showPasswordError()
    func showMainError()
}

final class SignUpViewModel {
    
    weak var delegate: SignUpViewModelDelegate?
    private let manager: CoreUsersDataManager
    
    init(manager: CoreUsersDataManager = CoreUsersDataManager()) {
        self.manager = manager
    }
    
    func didTapSignIn() {
        delegate?.navigateToSignIn()
    }
    
    func didTapSignUp(email: String?, password: String?, rememberMe: Bool) {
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
        
        if let _ = manager.checkUserWithEmail(email: email ?? "") {
            delegate?.showMainError()
        } else {
            manager.addUser(email: email ?? "", password: password ?? "")
            delegate?.navigateToSignIn()
        }
    }
}
