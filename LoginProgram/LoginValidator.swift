//
//  LoginValidator.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//

import Foundation

struct LoginValidator {

    func validate(username: String, password: String) -> Bool {

        if username.isEmpty || password.isEmpty {
            return false
        }

        return true
    }
}
