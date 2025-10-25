//
//  SwiftDataColorToken.swift
//  ShoppingList28
//
//  Created by Medina Huseynova on 24.10.25.
//

import SwiftUI

enum SLColorToken: String, CaseIterable {
    case slAdditionalBlue
    case slAdditionalGreen
    case slAdditionalPurple
    case slAdditionalRed
    case slAdditionalYellow
}

extension Color {
    static func fromToken(_ token: String) -> Color {
        switch token {
        case SLColorToken.slAdditionalBlue.rawValue:   return .slAdditionalBlue
        case SLColorToken.slAdditionalGreen.rawValue:  return .slAdditionalGreen
        case SLColorToken.slAdditionalPurple.rawValue: return .slAdditionalPurple
        case SLColorToken.slAdditionalRed.rawValue:    return .slAdditionalRed
        case SLColorToken.slAdditionalYellow.rawValue: return .slAdditionalYellow
        default: return .slAdditionalBlue
        }
    }
    
    var tokenName: String {
        if self == .slAdditionalBlue { return SLColorToken.slAdditionalBlue.rawValue }
        if self == .slAdditionalGreen { return SLColorToken.slAdditionalGreen.rawValue }
        if self == .slAdditionalPurple { return SLColorToken.slAdditionalPurple.rawValue }
        if self == .slAdditionalRed { return SLColorToken.slAdditionalRed.rawValue }
        if self == .slAdditionalYellow { return SLColorToken.slAdditionalYellow.rawValue }
        return SLColorToken.slAdditionalBlue.rawValue
    }
}
