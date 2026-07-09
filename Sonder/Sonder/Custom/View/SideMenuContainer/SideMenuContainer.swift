import SwiftUI

struct SideMenuContainer<Content>: View where Content: View {
    @Binding var isPresented: Bool
    
    var content: () -> Content
    
    var body: some View {
        ZStack(alignment: .bottom) {
            if isPresented {
                Color.black
                    .opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        isPresented.toggle()
                    }
                
                wrappedContent
                    .transition(.move(edge: .leading))
                    .background(.clear)
            }
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity,
            alignment: .bottom
        )
        .ignoresSafeArea()
        .animation(.easeInOut, value: isPresented)
    }
    
    
    private var wrappedContent: some View {
        HStack {
            ZStack {
                Rectangle()
                    .fill(Color.paper)
                    .frame(width: 270)
                    .shadow(radius: 5, x:0, y:3)
                
                content()
            }
            
            Spacer()
        }
        .background(.clear)
    }
}

#Preview {
    SideMenuContainer(isPresented: .constant(true)) {
        EmptyView()
    }
}
