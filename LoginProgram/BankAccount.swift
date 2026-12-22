//
//  BankAccount.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//



import Foundation

class BankAccount {

    var balance: Double = 0

    func deposit(_ amount: Double) -> Bool {

        if amount <= 0 {
            return false
        }

        balance += amount
        return true
    }

    func withdraw(_ amount: Double) -> Bool {

        if amount <= 0 {
            return false
        }

        if amount > balance {
            return false
        }

        balance -= amount
        return true
    }
}
