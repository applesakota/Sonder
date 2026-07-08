import SwiftUI

struct GetStartedView: View {
    var onContinue: () -> Void = {}

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            HeaderView(
                title: "Sonder",
                description: "Never show up empty-handed, or empty-minded."
            )

            Spacer()

            Button("Get started") {
                onContinue()
            }
            .buttonStyle(.primary)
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
