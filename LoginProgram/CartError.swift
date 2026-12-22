//
//  CartError.swift
//  LoginProgram
//
//  Created by Maliki Sreeja Reddy on 12/22/26.
//




import Foundation


struct Cart {

    private var items: [String: (price: Double, quantity: Int)] = [:]

    private var discount = false

    // Add item
    mutating func add(item: String, price: Double, quantity: Int) {

        if items[item] != nil {
            items[item]!.quantity += quantity
        }
        else {
            items[item] = (price: price, quantity: quantity)
        }
    }

    // Remove item
    mutating func remove(item: String) {
        items.removeValue(forKey: item)
    }

    // Apply discount code
    mutating func applyDiscountCode(_ code: String) -> Bool {

        if code == "SAVE10" {
            return true
        }
        else {
            return false
        }
    }

    // Calculate total
    var total: Double {

        var subtotal: Double = 0

        for item in items.values {
            subtotal += item.price * Double(item.quantity)
        }

        if items.isEmpty {
            return 0
        }

        // Apply 10% discount
        if discount {
            subtotal = subtotal * Double( "0.90")!
        }

        // Calculate shipping
        if subtotal > 100 {
            return subtotal
        }
        else {
            return subtotal + Double( "5.99")!
        }
    }
}
