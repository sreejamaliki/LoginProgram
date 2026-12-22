//
//  LeapYearTests.swift
//  LoginValidatorTests
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//


import XCTest
@testable import LoginProgram

final class LeapYearTests: XCTestCase {

    var leapYear: LeapYear!

    override func setUp() {
        leapYear = LeapYear()
    }

    override func tearDown() {
        leapYear = nil
    
    }

    func testYearDivisibleBy4() {
        XCTAssertTrue(leapYear.isLeapYear(2024))
    }

    func testYearDivisibleBy100() {
        XCTAssertFalse(leapYear.isLeapYear(1900))
    }

    func testYearDivisibleBy400() {
        XCTAssertTrue(leapYear.isLeapYear(2000))
    }

    func testNonLeapYear() {
        XCTAssertFalse(leapYear.isLeapYear(2023))
    }

    func testAnotherLeapYear() {
        XCTAssertTrue(leapYear.isLeapYear(2020))
    }
}
