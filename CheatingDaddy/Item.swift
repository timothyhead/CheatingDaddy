//
//  Item.swift
//  CheatingDaddy
//
//  Created by Timothy Head on 05/08/2025.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
