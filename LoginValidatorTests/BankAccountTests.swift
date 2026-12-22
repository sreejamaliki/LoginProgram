//
//  BankAccountTests.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//



import XCTest
@testable import LoginProgram

final class BankAccountTests: XCTestCase {

    var account: BankAccount!

    override func setUp() {
        account = BankAccount()
    }

    override func tearDown() {
        account = nil
    }

    func testInitialBalance() {
        XCTAssertEqual(account.balance, 0)
    }

    func testDeposit() {
        XCTAssertTrue(account.deposit(100))
        XCTAssertEqual(account.balance, 100)
    }

    func testWithdraw() {
        XCTAssertTrue(account.deposit(100))

        XCTAssertTrue(account.withdraw(30))
        XCTAssertEqual(account.balance, 70)
    }

    func testInsufficientFunds() {
        XCTAssertTrue(account.deposit(100))

        XCTAssertFalse(account.withdraw(150))
        XCTAssertEqual(account.balance, 100)
    }

    func testDepositZero() {
        XCTAssertFalse(account.deposit(0))
        XCTAssertEqual(account.balance, 0)
    }

    func testDepositNegativeAmount() {
        XCTAssertFalse(account.deposit(-50))
        XCTAssertEqual(account.balance, 0)
    }

    func testWithdrawZero() {
        XCTAssertTrue(account.deposit(100))

        XCTAssertFalse(account.withdraw(0))
        XCTAssertEqual(account.balance, 100)
    }

    func testWithdrawNegativeAmount() {
        XCTAssertTrue(account.deposit(100))

        XCTAssertFalse(account.withdraw(-20))
        XCTAssertEqual(account.balance, 100)
    }
}
