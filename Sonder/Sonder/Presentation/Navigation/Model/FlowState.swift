import Foundation
import Combine

final class FlowState: ObservableObject {
    @Published var path: [Flow]
    
    init(path: [Flow] = []) {
        self.path = path
    }
}

//MARK: - Managment
extension FlowState {
    func reset() {
        path.removeAll()
    }
    
    func push(_ flow: Flow) {
        guard path.last?.id != flow.id else { return }
        path.append(flow)
    }
    
    func pop(by count: Int = 1) {
        guard count > 0 else { return }
        for _ in 0..<count {
            guard !path.isEmpty else { break }
            path.removeLast()
        }
        
    }
}
