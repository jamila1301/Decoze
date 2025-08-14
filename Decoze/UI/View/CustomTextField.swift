//
//  CustomTextField.swift
//  Decoze
//
//  Created by Jamila Mahammadli on 12.08.25.
//

import UIKit

final class CustomTextField: UIView {
    
    var icon: UIImage? {
        didSet {
            leftImageView.image = icon
        }
    }
    
    var placeholder: String {
        get {
            textField.placeholder ?? ""
        }
        set {
            textField.attributedPlaceholder = NSAttributedString(
                string: newValue,
                attributes: [.foregroundColor: UIColor.white]
            )
        }
    }
    
    var isSecureTextEntry: Bool {
        get {
            textField.isSecureTextEntry
        }
        set {
            textField.isSecureTextEntry = newValue
        }
    }
    
    var text: String? {
        get {
            textField.text
        }
        set {
            textField.text = newValue
        }
    }
    
    private let leftImageView: UIImageView = {
        let v = UIImageView()
        v.contentMode = .scaleAspectFit
        v.tintColor = .white
        return v
    }()
    
    private let textField: UITextField = {
        let v = UITextField()
        v.textColor = .white
        v.borderStyle = .none
        v.backgroundColor = .clear
        v.isSecureTextEntry = true
        v.autocapitalizationType = .none
        return v
    }()
    
    private lazy var rightButton: UIButton = {
        let v = UIButton(type: .system)
        v.tintColor = .white
        v.isHidden = true
        v.addTarget(self, action: #selector(rightButtonTapped), for: .touchUpInside)
        return v
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        self.layer.cornerRadius = 25
        self.layer.borderWidth = 1
        self.layer.borderColor = UIColor(named: "lightGrayBorderColor")?.cgColor
        self.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(leftImageView)
        addSubview(textField)
        addSubview(rightButton)
        
        leftImageView.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.centerY.equalToSuperview()
            make.size.equalTo(24)
        }
        
        rightButton.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.size.equalTo(24)
        }
        
        textField.snp.makeConstraints { make in
            make.leading.equalTo(leftImageView.snp.trailing).offset(10)
            make.centerY.equalToSuperview()
            make.trailing.equalTo(rightButton.snp.leading).offset(-8)
        }
        
        self.snp.makeConstraints { make in
            make.height.equalTo(56)
        }
    }
    
    func showPasswordToggleButton(show: Bool) {
        rightButton.isHidden = !show
        if show {
            updateRightButtonIcon()
        }
    }
    
    private func updateRightButtonIcon() {
        let iconName = textField.isSecureTextEntry ? "eyeClosedIcon" : "eyeIcon"
        rightButton.setImage(UIImage(named: iconName), for: .normal)
    }
    
    @objc private func rightButtonTapped() {
        isSecureTextEntry.toggle()
        updateRightButtonIcon()
    }
    
}
