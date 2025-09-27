//
//  SignUpViewController.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 12.08.25.
//

import UIKit

final class SignUpViewController: UIViewController {
    
    private var isRemembered = false
    
    private let manager: CoreUsersDataManager = CoreUsersDataManager()
    
    private let topLabel: UILabel = {
        let v = UILabel()
        v.text = "Create your\ndecoze account"
        v.numberOfLines = 2
        v.textAlignment = .center
        v.font = .systemFont(ofSize: 32, weight: .bold)
        v.textColor = .white
        return v
    }()
    
    private let emailTextField: CustomTextField = {
        let v = CustomTextField()
        v.icon = .email
        v.placeholder = "Email"
        v.isSecureTextEntry = false
        v.showPasswordToggleButton(show: false)
        return v
    }()
    
    private let passwordTextField: CustomTextField = {
        let v = CustomTextField()
        v.icon = .password
        v.placeholder = "Password"
        v.isSecureTextEntry = true
        v.showPasswordToggleButton(show: true)
        return v
    }()
    
    private lazy var rememberMeCheckBox: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.rectangle, for: .normal)
        v.tintColor = .lightGray
        v.addTarget(self, action: #selector(didTapRememberMe), for: .touchUpInside)
        return v
    }()
    
    private let rememberMeLabel: UILabel = {
        let v = UILabel()
        v.text = "Remember me"
        v.textColor = .lightGrayBorder
        v.font = .systemFont(ofSize: 14, weight: .semibold)
        return v
    }()
    
    private lazy var signUpButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Sign Up", for: .normal)
        v.backgroundColor = .white
        v.setTitleColor(.black, for: .normal)
        v.layer.cornerRadius = 28
        v.titleLabel?.font = .systemFont(ofSize: 16, weight: .bold)
        v.addTarget(self, action: #selector(didTapSignUpButton), for: .touchUpInside)
        return v
    }()
    
    private let orContinueLabel: UILabel = {
        let v = UILabel()
        v.text = "or Continue with"
        v.textColor = .lightGrayBorder
        v.font = .systemFont(ofSize: 14, weight: .regular)
        v.textAlignment = .center
        return v
    }()
    
    private let facebookButton: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.facebook, for: .normal)
        v.tintColor = .white
        return v
    }()
    
    private let googleButton: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.google, for: .normal)
        v.tintColor = .white
        return v
    }()
    
    private let appleButton: UIButton = {
        let v = UIButton(type: .system)
        v.setImage(.apple, for: .normal)
        v.tintColor = .white
        return v
    }()
    
    private let facebookView: UIView = {
        let v = UIView()
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor(named: "lightGrayBorderColor")?.cgColor
        v.layer.cornerRadius = 10
        return v
    }()
    
    private let googleView: UIView = {
        let v = UIView()
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor(named: "lightGrayBorderColor")?.cgColor
        v.layer.cornerRadius = 10
        return v
    }()
    
    private let appleView: UIView = {
        let v = UIView()
        v.layer.borderWidth = 1
        v.layer.borderColor = UIColor(named: "lightGrayBorderColor")?.cgColor
        v.layer.cornerRadius = 10
        return v
    }()
    
    private let signInLabel: UILabel = {
        let v = UILabel()
        v.text = "Already have an account? "
        v.textColor = UIColor(named: "textLightGrayColor")
        v.font = .systemFont(ofSize: 14, weight: .regular)
        return v
    }()
    
    private lazy var signInButton: UIButton = {
        let v = UIButton(type: .system)
        v.setTitle("Sign in", for: .normal)
        v.setTitleColor(.yellowPrimary, for: .normal)
        v.titleLabel?.font = .systemFont(ofSize: 14, weight: .regular)
        v.addTarget(self, action: #selector(didTapSignInButton), for: .touchUpInside)
        return v
    }()
    
    private let signInStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 1
        v.alignment = .center
        v.distribution = .fillProportionally
        return v
    }()
    
    private let rememberStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.alignment = .center
        v.spacing = 8
        v.distribution = .fillProportionally
        v.isUserInteractionEnabled = true
        return v
    }()
    
    private let rememberView: UIView = {
        let v = UIView()
        v.isUserInteractionEnabled = true
        return v
    }()
    
    private let middleStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 23
        return v
    }()
    
    private let lowStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 16
        v.alignment = .center
        return v
    }()
    
    private let mainStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 28
        v.distribution = .fill
        return v
    }()
    
    private let socialStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .horizontal
        v.spacing = 24
        return v
    }()
    
    private let emailErrorLabel: UILabel = {
        let v = UILabel()
        v.text = "Please fill in this field."
        v.textColor = .red
        v.font = .systemFont(ofSize: 12)
        v.isHidden = true
        return v
    }()
    
    private let passwordErrorLabel: UILabel = {
        let v = UILabel()
        v.text = "Please fill in this field."
        v.textColor = .red
        v.font = .systemFont(ofSize: 12)
        v.isHidden = true
        return v
    }()
    
    private let mainErrorLabel: UILabel = {
        let v = UILabel()
        v.text = "User already exists."
        v.textColor = .red
        v.font = .systemFont(ofSize: 12)
        v.textAlignment = .center
        v.isHidden = true
        return v
    }()
    
    private let emailStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 4
        return v
    }()
    
    private let passwordStackView: UIStackView = {
        let v = UIStackView()
        v.axis = .vertical
        v.spacing = 4
        return v
    }()
        
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBarLeftButton()
    }
        
    private func setupNavigationBarLeftButton() {
        let leftButton = UIBarButtonItem(image: .arrowLeft, style: .done, target: self, action: #selector(didTapLeftButton))
        leftButton.tintColor = .screenBackground
        navigationItem.setLeftBarButton(leftButton, animated: true)
    }
    
    private func setupUI() {
        view.backgroundColor = .screenBackground
        
        [mainStackView, lowStackView, signInStackView].forEach { v in
            view.addSubview(v)
        }
        
        [topLabel, middleStackView].forEach { v in
            mainStackView.addArrangedSubview(v)
        }
        
        [emailStackView, passwordStackView, rememberView, mainErrorLabel, signUpButton].forEach { v in
            middleStackView.addArrangedSubview(v)
        }
        
        [rememberMeCheckBox, rememberMeLabel].forEach { v in
            rememberStackView.addArrangedSubview(v)
        }
        rememberView.addSubview(rememberStackView)
        
        [facebookView, googleView, appleView].forEach { v in
            socialStackView.addArrangedSubview(v)
        }
        
        [orContinueLabel, socialStackView].forEach { v in
            lowStackView.addArrangedSubview(v)
        }
        
        facebookView.addSubview(facebookButton)
        googleView.addSubview(googleButton)
        appleView.addSubview(appleButton)
        
        [signInLabel, signInButton].forEach { v in
            signInStackView.addArrangedSubview(v)
        }
        
        [emailTextField, emailErrorLabel].forEach { v in
            emailStackView.addArrangedSubview(v)
        }
        
        [passwordTextField, passwordErrorLabel].forEach { v in
            passwordStackView.addArrangedSubview(v)
        }
        
        rememberStackView.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
        
        rememberView.snp.makeConstraints { make in
            make.height.equalTo(6)
            make.horizontalEdges.equalToSuperview()
        }
                
        mainStackView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(30)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(25)
        }
        
        signInStackView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(20)
        }
        
        lowStackView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(signInStackView.snp.top).offset(-50)
            make.horizontalEdges.equalTo(view.safeAreaLayoutGuide).inset(25)
        }
        
        signUpButton.snp.makeConstraints { make in
            make.height.equalTo(56)
        }
        
        rememberMeCheckBox.snp.makeConstraints { make in
            make.size.equalTo(20)
        }
        
        facebookButton.snp.makeConstraints { make in
            make.verticalEdges.equalToSuperview().inset(14)
            make.horizontalEdges.equalToSuperview().inset(24)
        }
        
        googleButton.snp.makeConstraints { make in
            make.verticalEdges.equalToSuperview().inset(14)
            make.horizontalEdges.equalToSuperview().inset(24)
        }
        
        appleButton.snp.makeConstraints { make in
            make.verticalEdges.equalToSuperview().inset(14)
            make.horizontalEdges.equalToSuperview().inset(24)
        }
    }
        
    @objc private func didTapLeftButton() {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc private func didTapSignInButton() {
        self.navigationController?.popViewController(animated: true)
    }
    
    @objc private func didTapRememberMe() {
        isRemembered.toggle()
        if isRemembered {
            rememberMeCheckBox.setImage(.rectangleFill, for: .normal)
        } else {
            rememberMeCheckBox.setImage(.rectangle, for: .normal)
        }
    }
    
    @objc private func didTapSignUpButton() {
        [emailErrorLabel, passwordErrorLabel, mainErrorLabel].forEach { $0.isHidden = true }
        
        var isValid = true
        
        if (emailTextField.text ?? "").isEmpty {
            emailErrorLabel.isHidden = false
            isValid = false
        }
        
        if (passwordTextField.text ?? "").isEmpty {
            passwordErrorLabel.isHidden = false
            isValid = false
        }
        
        guard isValid else { return }
        
        if manager.checkUserWithEmail(email: emailTextField.text ?? "") != nil {
            mainErrorLabel.isHidden = false
            return
        } else {
            manager.addUser(
                email: emailTextField.text ?? "",
                password: passwordTextField.text ?? ""
            )
            let vc = SignInViewController()
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }

}
