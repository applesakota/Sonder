import SwiftUI

struct PrimaryButtonStyle: ButtonStyle {
    var backgroundColor: String = "ribbon"
    var height: CGFloat = UIConstant.Button.defaultHeight

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.instrumentSans(.semiBold, size: 17))
            .lineLimit(1)
            .foregroundStyle(Color("paper"))
            .frame(height: height)
            .frame(maxWidth: .infinity)
            .background(Color(backgroundColor))
            .clipShape(
                RoundedRectangle(
                    cornerRadius: UIConstant.Radius.x8,
                    style: .continuous
                )
            )
    }
}

extension ButtonStyle where Self == PrimaryButtonStyle {
    static var primary: PrimaryButtonStyle { PrimaryButtonStyle() }
}

#Preview {
    Button("Get started") {}
        .buttonStyle(.primary)
        .padding()
}
