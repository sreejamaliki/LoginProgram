//
//  Palindrome.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//

import Foundation

struct Palindrome {
    func isPalindrome (_ text : String) -> Bool {
        let original = text.lowercased().replacingOccurrences(of: " ", with: "")
        let reverse = String(original.reversed())
        if (reverse == original){
            return true
        }
        else {
            return false
        }
    }
}
