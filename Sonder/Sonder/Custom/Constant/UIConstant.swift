import Foundation

struct UIConstant {
    struct Button {
        static let defaultWidth: CGFloat = 44
        static let defaultHeight: CGFloat = 56
    }
    
    struct Spacing {
        static let zero: CGFloat = 0
        static let x: CGFloat = 8
        static let x2: CGFloat = 16
        static let x3: CGFloat = 24
        static let x4: CGFloat = 32
        static let x5: CGFloat = 40
        static let x6: CGFloat = 48
        static let x7: CGFloat = 56
        static let x8: CGFloat = 64
        static let x9: CGFloat = 72
        static let x10: CGFloat = 80
        static let x11: CGFloat = 88
        static let x12: CGFloat = 96
        static let x13: CGFloat = 104
    }

    struct Radius {
        static let x: CGFloat = 2
        static let x2: CGFloat = 4
        static let x3: CGFloat = 6
        static let x4: CGFloat = 8
        static let x5: CGFloat = 10
        static let x6: CGFloat = 12
        static let x7: CGFloat = 14
        static let x8: CGFloat = 16
    }
}


extension UIConstant.Spacing {
    struct Logo {
        static let `default`: CGFloat = 50
    }
}

extension UIConstant.Spacing {
    struct SideMenu {
        static let `default`: CGFloat = 12
        static let maxWidthLogo: CGFloat = 160
    }
}

extension UIConstant.Button {
    struct CloseButton {
        static let defaultWidth: CGFloat = 24
        static let defaultHeight: CGFloat = 24
    }
}
