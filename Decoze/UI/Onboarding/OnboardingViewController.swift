//
//  OnboardingViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 12.08.25.
//

import UIKit
import SnapKit

final class OnboardingViewController: UIViewController {
    
    private let vm = OnboardingViewModel()
    
    private let topImageView: UIImageView = {
        let v = UIImageView()
        v.image = .onboardingLogo
        return v
    }()
    
    private let welcomeLabel: UILabel = {
        let v = UILabel()
        v.text = "Welcome to"
        v.textColor = .white
        v.font = .systemFont(ofSize: 32, weight: .bold)
        return v
    }()
    
    private let decozeLabel: UILabel = {
        let v = UILabel()
        v.text = "decoze"
        v.textColor = .yellowPrimary
        v.font = .systemFont(ofSize: 32, weight: .bold)
        return v
    }()
    
    private let subtitleLabel: UILabel = {
        let v = UILabel()
        v.text = "Style your spaces & shop for all\nyour decor needs"
        v.textColor = .white
        v.numberOfLines = 2
        v.font = .systemFont(ofSize: 16, weight: .medium)
        v.textAlignment = .center
        return v
    }()
    
    private lazy var getStartedButton: UIButton = {
        let v = UIButton()
        v.setTitle("Get Started", for: .normal)
        v.backgroundColor = .yellowPrimary
        v.layer.cornerRadius = 28
        v.setTitleColor(.screenBackground, for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 16, weight: .bold)
        v.addTarget(self, action: #selector(didTapGetStartedButton), for: .touchUpInside)
        return v
    }()
    
    private let labelsStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.alignment = .center
        return v
    }()
    
    private let topStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 24
        v.alignment = .center
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 72
        v.alignment = .center
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        vm.delegate = self
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .screenBackground
        
        [mainStackView, getStartedButton].forEach { v in
            view.addSubview(v)
        }
        
        [welcomeLabel, decozeLabel].forEach { v in
            labelsStackView.addArrangedSubview(v)
        }
        
        [topImageView, labelsStackView].forEach { v in
            topStackView.addArrangedSubview(v)
        }
        
        [topStackView, subtitleLabel].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        mainStackView.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        
        topImageView.snp.makeConstraints { make in
            make.width.equalTo(42)
            make.height.equalTo(46)
        }
        
        getStartedButton.snp.makeConstraints { make in
            make.height.equalTo(56)
            make.horizontalEdges.equalToSuperview().inset(25)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).inset(20)
        }
    }
    
    @objc private func didTapGetStartedButton() {
        vm.didTapGetStarted()
    }
}

extension OnboardingViewController: OnboardingViewModelDelegate {
    func navigateToSignIn() {
        let vc = SignInViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}
