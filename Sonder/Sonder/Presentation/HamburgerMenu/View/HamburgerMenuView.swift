import SwiftUI

struct HamburgerMenuView: View {
//    @EnvironmentObject private var appState: AppState
    var onClose: () -> Void = {}
    @State private var isSDKVersionPresented: Bool = false
    @State private var selectedItem: MenuItem = .people

//    private let navigator: HamburgerMenuNavigatorProtocol

    enum MenuItem {
        case upcoming
        case people
        case addPerson
        case quickIdea
        case writeMessage
        case settings
    }

    var body: some View {
        VStack(
            alignment: .leading,
            spacing: UIConstant.Spacing.x2
        ) {
            
            Spacer()
                .frame(height: 50)
        
            HStack(spacing: UIConstant.Spacing.x4) {
                Image("Logo-Wordmark")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: UIConstant.Spacing.SideMenu.maxWidthLogo)


                Button {
                    onClose()
                } label: {
                    Image("icon-close-circle-duo")
                        .resizable()
                        .scaledToFit()
                        .frame(
                            width: UIConstant.Button.defaultWidth,
                            height: UIConstant.Button.defaultHeight
                        )
                }
            }

            contentSection()
            Spacer()
            versionSection()
        }
        .padding(.horizontal)
        .padding(.bottom, UIConstant.Spacing.x4)
    }
}

extension HamburgerMenuView {

    func contentSection() -> some View {
        VStack(
            alignment: .leading,
            spacing: UIConstant.Spacing.x3
        ) {
            section(title: "Browse") {
                row(icon: "bell", title: "Upcoming", item: .upcoming)
                row(icon: "person.2", title: "People", item: .people)
            }

            section(title: "Create") {
                row(icon: "plus", title: "Add person", item: .addPerson)
                row(icon: "wand.and.stars", title: "Quick idea", item: .quickIdea)
                row(icon: "envelope", title: "Write a message", item: .writeMessage)
            }

            

            row(icon: "gearshape", title: "Settings", item: .settings)
        }
    }

    func versionSection() -> some View {
        HStack(alignment: .center) {
            Text("Version 1.0.0")
                .font(.caption)
                .foregroundStyle(Color("ink-faint"))
        }
    }
}


private extension HamburgerMenuView {
    @ViewBuilder
    func section<Content: View>(
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(
            alignment: .leading,
            spacing: UIConstant.Spacing.x
        ) {
            Text(title)
                .font(.instrumentSans(.medium, size: 13))
                .tracking(2)
                .textCase(.uppercase)
                .foregroundStyle(Color("ink-faint"))
                .padding(.horizontal, UIConstant.Spacing.x2)

            content()
        }
    }

    @ViewBuilder
    func row(icon: String, title: String, item: MenuItem) -> some View {
        Button {
            selectedItem = item
            onClose()
        } label: {
            HStack(spacing: UIConstant.Spacing.x2) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .frame(width: 24)

                Text(title)
                    .font(.subtitle)
            }
            .foregroundStyle(Color("ink"))
            .padding(.horizontal, UIConstant.Spacing.x2)
            .padding(.vertical, UIConstant.Spacing.x)
            .background(selectedItem == item ? Color("paper-2") : .clear)
            .clipShape(
                RoundedRectangle(
                    cornerRadius: UIConstant.Radius.x8,
                    style: .continuous
                )
            )
        }
        .buttonStyle(.plain)
    }
}


#Preview {
    HamburgerMenuView()
}
