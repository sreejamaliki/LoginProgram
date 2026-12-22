//
//  SignUpViewController.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/21/26.
//

import UIKit

class SignUpViewController: UIViewController {
    
    private var firstNametf : UITextField = {
        
        let tf = UITextField()
        tf.placeholder = "First Name"
        tf.font = UIFont.systemFont(ofSize: 14)
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .next
        return tf
        
    }()
    private var lastNametf : UITextField = {
        
        let tf1 = UITextField()
        tf1.placeholder = "Last Name"
        tf1.font = UIFont.systemFont(ofSize: 14)
        tf1.borderStyle = .roundedRect
        tf1.returnKeyType = .next
        return tf1
        
    }()
    private var userNametf : UITextField = {
        
        let tf = UITextField()
        tf.placeholder = "UserName"
        tf.font = UIFont.systemFont(ofSize: 14)
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .next
        return tf
        
    }()
    private var passwordtf : UITextField = {
        let tf = UITextField()
        tf.placeholder = "Password"
        tf.font = UIFont.systemFont(ofSize: 14)
        tf.isSecureTextEntry = true
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .next
        return tf
    }()
    
    private var ConfirmPasswordtf : UITextField = {
        let tf = UITextField()
        tf.placeholder = "Password"
        tf.font = UIFont.systemFont(ofSize: 14)
        tf.isSecureTextEntry = true
        tf.borderStyle = .roundedRect
        tf.returnKeyType = .done
        return tf
    }()
    
    private var signUpButton : UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Sign Up", for: .normal)
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 15)
        button.setTitleColor(.white, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
        
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .gray
        
        view.addSubview(firstNametf)
        firstNametf.translatesAutoresizingMaskIntoConstraints = false
        firstNametf.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        firstNametf.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        firstNametf.widthAnchor.constraint(equalToConstant: view.frame.width - 64).isActive = true
        
        view.addSubview(lastNametf)
        lastNametf.translatesAutoresizingMaskIntoConstraints = false
        lastNametf.topAnchor.constraint(equalTo: firstNametf.bottomAnchor, constant: 10).isActive = true
        lastNametf.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        lastNametf.widthAnchor.constraint(equalToConstant: view.frame.width - 64).isActive = true
        
        view.addSubview(userNametf)
        userNametf.translatesAutoresizingMaskIntoConstraints = false
        userNametf.topAnchor.constraint(equalTo: lastNametf.bottomAnchor, constant: 10).isActive = true
        lastNametf.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
        lastNametf.widthAnchor.constraint(equalToConstant: view.frame.width - 64).isActive = true

        // Do any additional setup after loading the view.
    }
    
}

#Preview {
    
    SignUpViewController()
}
