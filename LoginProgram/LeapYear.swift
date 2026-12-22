//
//  LeapYear.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//


import Foundation

struct LeapYear {

    func isLeapYear(_ year: Int) -> Bool {

        if year % 400 == 0 {
            return true
        }
        else if year % 100 == 0 {
            return false
        }
        else if year % 4 == 0 {
            return true
        }
        else {
            return false
        }
    }
}

