import SwiftUI

// MARK: - Custom Font Families & Weights
extension Font {

    /// Instrument Sans — primary sans-serif family.
    enum InstrumentSans: String {
        case regular  = "InstrumentSans-Regular"
        case medium   = "InstrumentSans-Medium"
        case semiBold = "InstrumentSans-SemiBold"
        case bold     = "InstrumentSans-Bold"
    }

    /// Roboto — secondary sans-serif family.
    enum Roboto: String {
        case regular = "Roboto-Regular"
        case medium  = "Roboto-Medium"
        case bold    = "Roboto-Bold"
    }

    /// PT Serif — serif family.
    enum Serif: String {
        case regular    = "PTSerif-Regular"
        case italic     = "PTSerif-Italic"
        case bold       = "PTSerif-Bold"
        case boldItalic = "PTSerif-BoldItalic"
    }
}

// MARK: - Font Builders
extension Font {

    static func instrumentSans(_ weight: InstrumentSans, size: CGFloat) -> Font {
        .custom(weight.rawValue, size: size)
    }

    static func roboto(_ weight: Roboto, size: CGFloat) -> Font {
        .custom(weight.rawValue, size: size)
    }

    static func serif(_ weight: Serif, size: CGFloat) -> Font {
        .custom(weight.rawValue, size: size)
    }
}


extension Font {
    static let heroTitle = serif(.italic, size: 40)
    static let heading1  = instrumentSans(.bold, size: 28)
    static let heading2  = instrumentSans(.semiBold, size: 22)
    static let subtitle  = instrumentSans(.regular, size: 20)
    static let body      = roboto(.regular, size: 15)
    static let caption   = roboto(.regular, size: 12)
}
