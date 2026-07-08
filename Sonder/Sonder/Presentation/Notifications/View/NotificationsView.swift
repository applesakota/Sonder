//
//  NotificationsView.swift
//  Sonder
//
//  Created by Petar Sakotic on 7/8/26.
//

import SwiftUI

struct NotificationsView: View {
    var onEnable: () -> Void = {}
    var onSkip: () -> Void = {}

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: UIConstant.Spacing.x3) {
                NotifiIconView()

                HeaderView(
                    title: "We'll nudge you with time to actually act.",
                    description: "Reminders land days before each date, not the morning of — enough time to think, not panic."
                )
            }
            .padding(.top, UIConstant.Spacing.x8)

            Spacer()

            VStack(spacing: UIConstant.Spacing.x2) {
                Button("Enable notifications") {
                    onEnable()
                }
                .buttonStyle(.primary)

                Button {
                    onSkip()
                } label: {
                    Text("Maybe later")
                        .font(.instrumentSans(.semiBold, size: 17))
                        .foregroundStyle(Color("ink-soft"))
                }
                .buttonStyle(.plain)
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
    NotificationsView()
}
