import SwiftUI

struct HeaderView: View {
    let title: String
    let description: String

    var body: some View {
        VStack(
            spacing: UIConstant.Spacing.x2
        ) {
            Text(title)
                .font(.heroTitle)
                .foregroundStyle(Color("ink"))

            Text(description)
                .font(.subtitle)
                .foregroundStyle(Color("ink-soft"))
                .multilineTextAlignment(.center)
        }
    }
}

#Preview {
    HeaderView(
        title: "Sonder",
        description: "Never show up empty-handed, or empty-minded."
    )
}
