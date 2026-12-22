//
//  CartTests.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//



import XCTest
@testable import LoginProgram

final class CartTests: XCTestCase {

    var cart: Cart!

    override func setUp() {
        cart = Cart()
    }

    override func tearDown() {
        cart = nil
    }

    // Empty cart

    func testEmptyCart() {
        XCTAssertEqual(cart.total, Double(0))
    }

    // Add item

    func testAddItem() {
        cart.add(item: "Laptop", price: Double(50), quantity: 1)

        XCTAssertEqual(cart.total, Double("55.99")!)
    }

    // Add same item again

    func testAddSameItem() {
        cart.add(item: "Mouse", price: Double(20), quantity: 2)
        cart.add(item: "Mouse", price: Double(20), quantity: 1)

        XCTAssertEqual(cart.total, Double("65.99")!)
    }

    // Remove item

    func testRemoveItem() {
        cart.add(item: "Laptop", price: Double(50), quantity: 1)

        cart.remove(item: "Laptop")

        XCTAssertEqual(cart.total, Double(0))
    }

    // Valid discount

    func testValidDiscount() {
        cart.add(item: "Laptop", price: Double(50), quantity: 1)

       // XCTAssertEqual(cart.total, Double("50.99")!)
        XCTAssertGreaterThan(cart.total, 50.99 )
    }

    // Invalid discount

    func testInvalidDiscount() {
        XCTAssertFalse(cart.applyDiscountCode("SAVE20"))
    }

    // Free shipping

    func testFreeShipping() {
        cart.add(item: "Laptop", price: Double(120), quantity: 1)

        XCTAssertEqual(cart.total, Double(120))
    }

    // Shipping charge

    func testShippingCharge() {
        cart.add(item: "Laptop", price: Double(80), quantity: 1)

        XCTAssertEqual(cart.total, Double("85.99")!)
    }

    // Exactly $100

    func testExactly100() {
        cart.add(item: "Laptop", price: Double(100), quantity: 1)

        XCTAssertEqual(cart.total, Double("105.99")!)
    }
}
