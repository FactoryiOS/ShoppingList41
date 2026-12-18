//
//  SLIcon+ImageResource.swift
//  ShoppingList41
//
//  Created by Vitaly Kashavkin on 18.12.2026.
//

import SwiftUI

extension SLIcon {
    /// Типобезопасная ссылка на ассет иконки.
    var imageResource: ImageResource {
        switch self {
        case .snow: .iconSnow
        case .airplane: .iconAirplane
        case .alert: .iconAlert
        case .balloon: .iconBalloon
        case .bandage: .iconBandage
        case .barbell: .iconBarbell
        case .bed: .iconBed
        case .briefcase: .iconBriefcase
        case .build: .iconBuild
        case .business: .iconBusiness
        case .calendarNumber: .iconCalendarNumber
        case .gift: .iconGift
        case .colorPalette: .iconColorPalette
        case .cart: .iconCart
        case .car: .iconCar
        case .fastFood: .iconFastFood
        case .paw: .iconPaw
        case .gameController: .iconGameController
        }
    }
}
