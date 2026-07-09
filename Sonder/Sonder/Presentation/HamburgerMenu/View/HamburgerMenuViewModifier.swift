import SwiftUI


struct HamburgerMenuViewModifier: ViewModifier {
    @Binding private var isPresented: Bool
    
//    private let navigator: HamburgerMenuNavigatorProtcol
    
    init(isPresented: Binding<Bool>) {
        _isPresented = isPresented
    }
    
    func body(content: Content) -> some View {
        ZStack {
            content
            
            SideMenuContainer(isPresented: $isPresented) {
                HamburgerMenuView(
                    onClose: { isPresented = false }
                )
            }
        }
    }
}

extension View {
    func hamburgerMenu(isPresented: Binding<Bool>) -> some View {
        modifier(HamburgerMenuViewModifier(isPresented: isPresented))
    }
}
