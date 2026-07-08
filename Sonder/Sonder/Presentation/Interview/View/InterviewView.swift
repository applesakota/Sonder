//
//  InterviewView.swift
//  Sonder
//
//  Created by Petar Sakotic on 7/8/26.
//

import SwiftUI

struct InterviewView: View {
    var onContinue: () -> Void = {}

    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: UIConstant.Spacing.x5) {
                HeaderView(
                    overline: "How it works",
                    title: "Tell us about them, not forms.",
                    description: "A short conversation builds a real picture of who someone is — not just a birthdate."
                )

                InterviewIntroView(
                    question: "What does she love spending time on?",
                    answer: "Hiking, and she's obsessed with specialty coffee"
                )
            }

            Spacer()

            Button("Continue") {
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
    InterviewView()
}
