import SwiftUI
import Combine

struct FlowStack<Content: View>: View {
    @ObservedObject var flowState: FlowState
    @Binding var isProcessing: Bool
    @ViewBuilder let content: () -> Content
    
    private let builder: FlowBuilderProtocol
    
    public init(
        flowState: FlowState,
        builder: FlowBuilderProtocol,
        isProcessing: Binding<Bool>,
        content: @escaping () -> Content,
    ) {
        _isProcessing = isProcessing
        self.flowState = flowState
        self.builder = builder
        self.content = content
    }
    
    public var body: some View {
        ZStack {
            content()
                .allowsHitTesting(isBaseInteractionAvailable)
                .accessibilityHidden(!isBaseInteractionAvailable)
                
            
            stack()
        }
    }
}

//MARK: - Subviews
private extension FlowStack {
    @ViewBuilder
    func stack() -> some View {
        ForEach(flowState.path) { flow in
            let isAvailable = isInteractionAvailable(for: flow)
            root(for: flow)
                .allowsHitTesting(isAvailable)
                .accessibilityHidden(!isAvailable)
        }
    }
    
    @ViewBuilder
    func root(for flow: Flow) -> some View {
        builder
            .build(flow: flow)
            .root(flow: flow, isProcessing: $isProcessing) {
                flowState.pop()
            }
    }
}

//MARK: - Methods
private extension FlowStack {
    var isBaseInteractionAvailable: Bool {
        flowState.path.isEmpty
    }
    
    func isInteractionAvailable(for flow: Flow) -> Bool {
        flowState.path.last?.id == flow.id
    }
}
