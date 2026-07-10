import Foundation

final class Flow {
    public let type: `Type`
    public let navigationState: NavigationState
    
    init(type: `Type`, navigationState: NavigationState = .init()) {
        self.type = type
        self.navigationState = navigationState
    }
}

//MARK: Identifiable
extension Flow: Identifiable {
    public var id: String {
        return type.id
    }
}
