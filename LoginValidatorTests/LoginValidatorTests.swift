//
//  LoginValidatorTests.swift
//  LoginValidatorTests
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//


import XCTest
@testable import LoginProgram

final class LoginValidatorTests: XCTestCase {

    var validator = LoginValidator()

    // MARK: - Setup

    override func setUp() {
        validator = LoginValidator()
    }

    // MARK: - Tear Down

    override func tearDown() {
    }

    // MARK: - Valid Username and Password

    func testValidCredentials() {

        let result = validator.validate( username: "Sreeja", password: "12345678")
        XCTAssertTrue(result)
    }

    // MARK: - Empty Username

    func testEmptyUsername() {

        let result = validator.validate( username: "", password: "12345678")
        XCTAssertFalse(result)
    }

    // MARK: - Empty Password

    func testEmptyPassword() {

        let result = validator.validate( username: "Sreeja", password: "")
        XCTAssertFalse(result)
    }

    // MARK: - Both Empty

    func testBothEmpty() {

        let result = validator.validate( username: "Sreeja", password: "")
        XCTAssertFalse(result)
    }

    // MARK: - Different Valid Credentials

    func testDifferentValidCredentials() {

        let result = validator.validate(username: "Student", password: "Welcome123")
        XCTAssertTrue(result)
    }
}
