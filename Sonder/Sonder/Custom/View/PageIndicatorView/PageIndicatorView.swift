import SwiftUI

struct PageIndicatorView: View {
    let numberOfPages: Int
    let selectedIndex: Int

    private let dotSize: CGFloat = 8
    private let selectedWidth: CGFloat = 22

    var body: some View {
        HStack(
            spacing: UIConstant.Spacing.x
        ) {
            ForEach(0..<numberOfPages, id: \.self) { index in
                Capsule()
                    .fill(index == selectedIndex ? Color("ribbon") : Color("line"))
                    .frame(
                        width: index == selectedIndex ? selectedWidth : dotSize,
                        height: dotSize
                    )
            }
        }
        .animation(.easeInOut, value: selectedIndex)
    }
}

#Preview {
    PageIndicatorView(
        numberOfPages: 3,
        selectedIndex: 0
    )
}
