import SwiftUI
import Combine

final class NavigationState: ObservableObject {
    @Published public var path: NavigationPath
    
    public init(path: NavigationPath = .init()) {
        self.path = path
    }
}


//MARK: - Computed Properties
extension NavigationState {
    var isRoot: Bool {
        path.isEmpty
    }
}

//MARK: - Managment
extension NavigationState {
    func push<Destination: Hashable>(_ destination: Destination) {
        path.append(destination)
    }
    
    func pop(by count: Int = 1) {
        guard count > 0 else { return }
        for _ in 0..<count {
            guard !path.isEmpty else { break }
            path.removeLast()
        }
    }
    
    func reset() {
        path.removeLast(path.count)
    }
}
