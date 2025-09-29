//
//  ProfileViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 14.08.25.
//

import UIKit

final class ProfileViewController: UIViewController {
    
    private let userDefaultsHelper: UserDefaultsHelper = UserDefaultsHelperImpl()
    
    private let profileImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFit
        v.clipsToBounds = true
        v.layer.cornerRadius = 60
        v.image = UIImage.noProfile
        return v
    }()
    
    private let fullNameLabel: UILabel = {
        let v = UILabel()
        v.text = "Your Name"
        v.font = .systemFont(ofSize: 20, weight: .bold)
        v.textAlignment = .center
        v.textColor = .yellowPrimary
        return v
    }()
    
    private let profileStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 15
        v.alignment = .center
        return v
    }()
    
    private let heartButton: UIButton = {
        let v = UIButton()
        v.setImage(.heart2, for: .normal)
        return v
    }()
    
    private let cartButton: UIButton = {
        let v = UIButton()
        v.setImage(.basket, for: .normal)
        return v
    }()
    
    private let heartView: UIView = {
        let v = UIView()
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor.lightGrayBorder.cgColor
        v.layer.cornerRadius = 10
        return v
    }()
    
    private let cartView: UIView = {
        let v = UIView()
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor.lightGrayBorder.cgColor
        v.layer.cornerRadius = 10
        return v
    }()
    
    private let buttonsStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 24
        v.alignment = .center
        return v
    }()
    
    private lazy var privacyPolicyButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Privacy Policy", for: .normal)
        v.setTitleColor(.text, for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 12)
        v.backgroundColor = .clear
        v.addTarget(self, action: #selector(didTapPrivacyPolicy), for: .touchUpInside)
        return v
    }()
    
    private lazy var paymentsButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Payments", for: .normal)
        v.setTitleColor(.text, for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 12)
        v.backgroundColor = .clear
        v.addTarget(self, action: #selector(didTapPayments), for: .touchUpInside)
        return v
    }()
    
    private lazy var notificationButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Notification", for: .normal)
        v.setTitleColor(.text, for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 12)
        v.backgroundColor = .clear
        v.addTarget(self, action: #selector(didTapNotification), for: .touchUpInside)
        return v
    }()
    
    private lazy var securityButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Security", for: .normal)
        v.setTitleColor(.text, for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 12)
        v.backgroundColor = .clear
        v.addTarget(self, action: #selector(didTapSecurity), for: .touchUpInside)
        return v
    }()
    
    private lazy var settingsButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Settings", for: .normal)
        v.setTitleColor(.text, for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 12)
        v.backgroundColor = .clear
        v.addTarget(self, action: #selector(didTapSettings), for: .touchUpInside)
        return v
    }()
    
    private lazy var helpCenterButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Help Center", for: .normal)
        v.setTitleColor(.text, for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 12)
        v.backgroundColor = .clear
        v.addTarget(self, action: #selector(didTapHelpCenter), for: .touchUpInside)
        return v
    }()
    
    private let topStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 22
        return v
    }()
    
    private let bottomStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 22
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.alignment = .center
        return v
    }()
    
    private let languageLabel: UILabel = {
        let v = UILabel()
        v.text = "Language"
        v.textColor = .text
        v.font = .systemFont(ofSize: 16, weight: .medium)
        v.textAlignment = .left
        return v
    }()
    
    private let languageValueLabel: UILabel = {
        let v = UILabel()
        v.text = "English (US)"
        v.textColor = .white
        v.font = .systemFont(ofSize: 10)
        v.textAlignment = .right
        return v
    }()
    
    private lazy var languageStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 130
        v.isUserInteractionEnabled = true
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(didTapLanguage))
        v.addGestureRecognizer(tapGesture)
        return v
    }()
    
    private let languageView: UIView = {
        let v = UIView()
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor.lightGrayBorder.cgColor
        v.layer.cornerRadius = 22
        return v
    }()
    
    private lazy var logoutButton: UIButton = {
        let v = UIButton()
        v.setTitle("   Logout", for: .normal)
        v.setTitleColor(.redPrimary, for: .normal)
        v.setImage(.logout, for: .normal)
        v.imageView?.contentMode = .scaleAspectFit
        v.addTarget(self, action: #selector(didTapLogout), for: .touchUpInside)
        return v
    }()
    
    private let parentStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 20
        v.alignment = .center
        v.distribution = .equalSpacing
        return v
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Profile"
        setupUI()
    }
    
    private func setupUI() {
        
        view.addSubview(parentStackView)
        
        [profileStackView, buttonsStackView, mainStackView, languageView, logoutButton].forEach { v in
            parentStackView.addArrangedSubview(v)
        }
        
        [profileImageView, fullNameLabel].forEach { v in
            profileStackView.addArrangedSubview(v)
        }
        
        heartView.addSubview(heartButton)
        cartView.addSubview(cartButton)
        
        [heartView, cartView].forEach { v in
            buttonsStackView.addArrangedSubview(v)
        }
        
        [privacyPolicyButton, paymentsButton, notificationButton].forEach { v in
            topStackView.addArrangedSubview(v)
        }
        
        [securityButton, settingsButton, helpCenterButton].forEach { v in
            bottomStackView.addArrangedSubview(v)
        }
        
        [topStackView, bottomStackView].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        [languageLabel, languageValueLabel].forEach { v in
            languageStackView.addArrangedSubview(v)
        }
        
        languageView.addSubview(languageStackView)
        
        parentStackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(40)
            make.horizontalEdges.equalToSuperview().inset(24)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(10)
        }
        
        profileImageView.snp.makeConstraints { make in
            make.size.equalTo(120)
        }
        
        heartButton.snp.makeConstraints { make in
            make.size.equalTo(30)
            make.edges.equalToSuperview().inset(15)
        }
        
        cartButton.snp.makeConstraints { make in
            make.size.equalTo(30)
            make.edges.equalToSuperview().inset(15)
        }
        
        languageStackView.snp.makeConstraints { make in
            make.verticalEdges.equalToSuperview().inset(15)
            make.horizontalEdges.equalToSuperview().inset(28)
        }
        
        logoutButton.snp.makeConstraints { make in
            make.height.equalTo(40)
        }
    }
    
    @objc private func didTapLogout() {
        userDefaultsHelper.save(key: .isSignedIn, value: false)
        userDefaultsHelper.save(key: .userId, value: "")
        
        guard let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate,
              let window = sceneDelegate.window else { return }
        
        let onboardingVC = OnboardingViewController()
        window.rootViewController = UINavigationController(rootViewController: onboardingVC)
    }
    
    @objc private func didTapPrivacyPolicy() {}
    
    @objc private func didTapPayments() {}
    
    @objc private func didTapNotification() {}
    
    @objc private func didTapSecurity() {}
    
    @objc private func didTapSettings() {}
    
    @objc private func didTapHelpCenter() {}
    
    @objc private func didTapLanguage() {}
    
}
