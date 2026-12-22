//
//  ViewController.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/18/26.
//

import UIKit

class ViewController: UIViewController {

    private var textField : UITextField = {
        let tf = UITextField()
        tf.placeholder = "Username"
        tf.font = UIFont.systemFont(ofSize: 14)
        tf.keyboardType = .emailAddress
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .search
        return tf
    }()
    
    private var textField1 : UITextField = {
        let tf1 = UITextField()
        tf1.placeholder = "Password"
        tf1.font = UIFont.systemFont(ofSize: 14)
        tf1.isSecureTextEntry = true
        tf1.borderStyle = .roundedRect
        tf1.returnKeyType = .search
        return tf1
    }()
    
    private var showNameButton : UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Login", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 15)
        button.setTitleColor(.white, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
        
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .gray
        
        view.addSubview(textField)
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        textField.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        textField.widthAnchor.constraint(equalToConstant: view.frame.width - 64).isActive = true
        
        view.addSubview(textField1)
        textField1.translatesAutoresizingMaskIntoConstraints = false
        textField1.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 10).isActive = true
        textField1.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        textField1.widthAnchor.constraint(equalToConstant: view.frame.width - 64).isActive = true
        
        
        
        view.addSubview(showNameButton)
        showNameButton.widthAnchor.constraint(equalToConstant: 250).isActive = true
        showNameButton.heightAnchor.constraint(equalToConstant: 45).isActive = true
        showNameButton.backgroundColor = .systemBlue
        showNameButton.layer.cornerRadius = 10
        showNameButton.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        showNameButton.topAnchor.constraint(equalTo: textField1.bottomAnchor, constant: 10).isActive = true

        // Do any additional setup after loading the view.
    }

}

#Preview {
    ViewController()
}

