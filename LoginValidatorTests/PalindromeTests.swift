//
//  PalindromeTests.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//



import XCTest
@testable import LoginProgram

final class PalindromeTests: XCTestCase {
    
    var palindrome = Palindrome()

    // MARK: - Setup

    override func setUp() {
        palindrome = Palindrome()
    }

    // MARK: - Tear Down

    override func tearDown() {
    }

    func testIsPalindrome() {
        XCTAssertTrue(palindrome.isPalindrome("racecar"))
    }

    func testIsNotPalindrome() {
        XCTAssertFalse(palindrome.isPalindrome("hello"))
    }

    func testIgnoreCase() {
        XCTAssertTrue(palindrome.isPalindrome("Madam"))
    }

    func testIgnoreSpaces() {
        XCTAssertTrue(palindrome.isPalindrome("Never odd or even"))
    }

    func testEmptyString() {
        XCTAssertTrue(palindrome.isPalindrome(""))
    }
}
