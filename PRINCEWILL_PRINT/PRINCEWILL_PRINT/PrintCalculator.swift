//
//  PrintCalculator.swift
//  PRINCEWILL_PRINT
//
//  Created by APPLE on 6/2/26.
//


import Foundation

class PrintCalculator {

    static let taxRate = 0.13
    static let deliveryFee = 5.99

    static func unitPrice( type: PrintType, size: String) -> Double {
        
        switch type {

        case .photo:

            switch size {
            case "4x6":
                return 6.99

            case "6x8":
                return 8.99

            case "8x12":
                return 10.99

            default:
                return 0.0
            }

        case .canvas:

            switch size {
            case "12x16":
                return 14.99

            case "16x20":
                return 18.99

            case "18x24":
                return 22.99

            default:
                return 0.0
            }
            
        case .board:
            switch size {
            case "20x30":
                return 25.99
                
            case "18x25":
                return 23.59
                
            default:
                return 0.0
            }
        }
    }

    static func calculate(order: PrintOrder) -> (
        subtotal: Double,
        discount: Double,
        tax: Double,
        grandTotal: Double
    ) {

        let subtotal = unitPrice(
            type: order.printType,
            size: order.printSize
        ) * Double(order.quantity)

        var discount = 0.0

        if order.couponCode.uppercased().starts(with: "PRINT") {

            discount = subtotal * 0.30

            if discount > 15 {
                discount = 15
            }
        }

        let amountAfterDiscount =
        subtotal - discount

        let tax =
        amountAfterDiscount * taxRate

        let deliveryCost =
        order.delivery ? deliveryFee : 0

        let grandTotal =
        amountAfterDiscount + tax + deliveryCost

        return (
            subtotal,
            discount,
            tax,
            grandTotal
        )
    }
}
