import SwiftUI

struct HeaderView: View {
    var overline: String? = nil
    let title: String
    let description: String

    var body: some View {
        VStack(
            spacing: UIConstant.Spacing.x2
        ) {
            if let overline {
                Text(overline)
                    .font(.instrumentSans(.medium, size: 13))
                    .tracking(2)
                    .textCase(.uppercase)
                    .foregroundStyle(Color("ink-faint"))
            }

            Text(title)
                .font(.heroTitle)
                .foregroundStyle(Color("ink"))
                .multilineTextAlignment(.center)

            Text(description)
                .font(.subtitle)
                .foregroundStyle(Color("ink-soft"))
                .multilineTextAlignment(.center)
        }
    }
}

#Preview {
    HeaderView(
        overline: "How it works",
        title: "Sonder",
        description: "Never show up empty-handed, or empty-minded."
    )
}
