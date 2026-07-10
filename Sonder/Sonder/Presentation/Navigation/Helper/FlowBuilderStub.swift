import SwiftUI

final class FlowBuilderStub: FlowBuilderProtocol {
    func build(flow: Flow) -> AnyView {
        AnyView(EmptyView())
    }
}
