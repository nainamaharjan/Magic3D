//
//  GenerateView.swift
//  RoomCaptureApp
//
//  Created by Naina  on 20/05/2024.
//

import Foundation
import UIKit
import SceneKit

class GenerateView: UIView {
    
    lazy var wrapperView: UIView = {
        let view = UIView()
        return view
    }()
    
    lazy var modelViewer: SCNView = SCNView(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
    
    lazy var mainStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.isUserInteractionEnabled = true
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.spacing = 15
        stackView.axis = .vertical
        return stackView
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Enter a prompt"
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var subtitle: UILabel = {
        let label = UILabel()
        label.text = "Enter a Style Prompt"
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy var promptTextField: UITextField = {
        let textfield = UITextField()
        //        textfield.text = "Enter text"
        textfield.textColor = .black
        textfield.layer.borderColor = UIColor.black.cgColor
        textfield.layer.borderWidth = 1
        textfield.layer.cornerRadius = 16
        textfield.setLeftPaddingPoints(16)
        textfield.translatesAutoresizingMaskIntoConstraints = false
        return textfield
    }()
    
    lazy var stylePromtField: UITextField = {
        let textfield = UITextField()
        //        textfield.text = "Enter text"
        textfield.textColor = .black
        textfield.layer.borderColor = UIColor.black.cgColor
        textfield.layer.borderWidth = 1
        textfield.layer.cornerRadius = 16
        textfield.setLeftPaddingPoints(16)
        textfield.translatesAutoresizingMaskIntoConstraints = false
        return textfield
    }()
    
    lazy var spacerButton: UIView = {
        let view = UIView()
        return view
    }()
    
    lazy var generateButton: UIButton = {
        let btn = UIButton()
        btn.setTitle("Generate", for: .normal)
        btn.backgroundColor = .black
        btn.layer.cornerRadius = 16
        btn.addTarget(self, action: #selector(generateClicked), for: .touchUpInside)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()
    
    var generateClickedAction: ((String, String) -> Void)?
    
    override func layoutSubviews() {
        self.addSubview(wrapperView)
        wrapperView.fillSuperview()
        wrapperView.addSubview(mainStackView)
        [titleLabel, promptTextField, subtitle, stylePromtField, spacerButton, generateButton].forEach {mainStackView.addArrangedSubview($0)}
        setupView()
    }
    
    func setupView() {
        mainStackView.anchor(top: wrapperView.safeAreaLayoutGuide.topAnchor, leading: wrapperView.leadingAnchor, bottom: nil, trailing: wrapperView.trailingAnchor, padding: .init(top: 20, left: 16, bottom: 0, right: 16))
        promptTextField.heightAnchor.constraint(equalToConstant: 50).isActive = true
        stylePromtField.heightAnchor.constraint(equalToConstant: 50).isActive = true
        spacerButton.heightAnchor.constraint(equalToConstant: 20).isActive = true
        generateButton.heightAnchor.constraint(equalToConstant: 60).isActive = true
    }
    
    @objc func generateClicked() {
                if (promptTextField.text?.isEmpty == true && stylePromtField.text?.isEmpty == true) {
                    Banner.show(status: .error, title: "", message: "Please fill the prompt")
                } else {
                    self.generateClickedAction?(promptTextField.text ?? "",stylePromtField.text ?? "")
                }
    }
    
}
