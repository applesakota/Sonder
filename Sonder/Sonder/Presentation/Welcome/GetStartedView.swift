import SwiftUI

struct GetStartedView: View {
    @State private var currentPage = 0

    var body: some View {
            VStack(spacing: 0) {
                Spacer()

                HeaderView(
                    title: "Sonder",
                    description: "Never show up empty-handed, or empty-minded."
                )

                Spacer()

                VStack(spacing: UIConstant.Spacing.x3) {
                    Button("Get started") {

                    }
                    .buttonStyle(.primary)

                    PageIndicatorView(
                        numberOfPages: 3,
                        selectedIndex: currentPage
                    )
                }
            }
            .padding()
            .background(
                Color("paper")
                    .ignoresSafeArea()
            )
    }
}

#Preview {
    GetStartedView()
}
