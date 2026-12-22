enum MeasurementUnit: String, CaseIterable, Codable {
    case piece = "шт."
    case kilogram = "кг"
    case gram = "г"
    case liter = "л"
    case milliliter = "мл"
    
    var pickerTitle: String {
        self == .piece ? "шт" : rawValue
    }
}
