//
//  OnboardingViewModel.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 27.09.25.
//

import Foundation

protocol OnboardingViewModelDelegate: AnyObject {
    func navigateToSignIn()
}

final class OnboardingViewModel {
    
    weak var delegate: OnboardingViewModelDelegate?
    
    func didTapGetStarted() {
        delegate?.navigateToSignIn()
    }
}
