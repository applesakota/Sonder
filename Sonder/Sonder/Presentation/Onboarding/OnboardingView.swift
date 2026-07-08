//
//  OnboardingView.swift
//  Sonder
//
//  Created by Petar Sakotic on 7/8/26.
//

import SwiftUI

struct OnboardingView: View {
    var onFinish: () -> Void = {}
    @State private var page = 0

    var body: some View {
        VStack(spacing: UIConstant.Spacing.x) {
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .transition(
                    .asymmetric(
                        insertion: .move(edge: .trailing),
                        removal: .move(edge: .leading)
                    )
                )

            PageIndicatorView(
                numberOfPages: 3,
                selectedIndex: page
            )
            .padding(.bottom, UIConstant.Spacing.x)
        }
        .background(
            Color("paper")
                .ignoresSafeArea()
        )
    }

    @ViewBuilder
    private var content: some View {
        switch page {
        case 0:
            GetStartedView(onContinue: { goTo(1) })
        case 1:
            InterviewView(onContinue: { goTo(2) })
        default:
            NotificationsView(
                onEnable: { onFinish() },
                onSkip: { onFinish() }
            )
        }
    }

    private func goTo(_ index: Int) {
        withAnimation(.easeInOut) {
            page = index
        }
    }
}

#Preview {
    OnboardingView()
}
