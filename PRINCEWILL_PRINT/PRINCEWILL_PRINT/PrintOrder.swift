//
//  PrintOrder.swift
//  PRINCEWILL_PRINT
//
//  Created by APPLE on 6/2/26.
//

import Foundation

enum PrintType: String, CaseIterable {
    case photo = "Photo"
    case canvas = "Canvas"
    case board = "Board"

    var sizes: [String] {
        switch self {
        case .photo:
            return ["4x6", "6x8", "8x12"]

        case .canvas:
            return ["12x16", "16x20", "18x24"]
            
        case .board:
            return ["20x30", "18x25"]
        }
        
    }
}

struct PrintOrder {
    var printType: PrintType
    var printSize: String
    var quantity: Int
    var phoneNumber: String
    var couponCode: String
    var delivery: Bool
}
