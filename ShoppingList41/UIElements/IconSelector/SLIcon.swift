//
//  SLIcon.swift
//  ShoppingList41
//

/// Иконка списка. `rawValue` совпадает с именем ассета в `Assets.xcassets/Images/Icons`.
enum SLIcon: String, CaseIterable, Identifiable {
    case snow = "iconSnow"
    case airplane = "iconAirplane"
    case alert = "iconAlert"
    case balloon = "iconBalloon"
    case bandage = "iconBandage"
    case barbell = "iconBarbell"
    case bed = "iconBed"
    case briefcase = "iconBriefcase"
    case build = "iconBuild"
    case business = "iconBusiness"
    case calendarNumber = "iconCalendarNumber"
    case gift = "iconGift"
    case colorPalette = "iconColorPalette"
    case cart = "iconCart"
    case car = "iconCar"
    case fastFood = "iconFastFood"
    case paw = "iconPaw"
    case gameController = "iconGameController"

    var id: String { rawValue }
}
