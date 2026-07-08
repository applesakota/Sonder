//
//  InterviewIntroView.swift
//  Sonder
//
//  Created by Petar Sakotic on 7/8/26.
//

import SwiftUI

struct InterviewIntroView: View {
    let question: String
    let answer: String

    var body: some View {
        VStack(
            alignment: .leading,
            spacing: UIConstant.Spacing.x3
        ) {
            Text(question)
                .font(.subtitle)
                .foregroundStyle(Color("ink"))
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(
                spacing: 0
            ) {
                Spacer(
                    minLength: UIConstant.Spacing.x6
                )

                Text(answer)
                    .font(.subtitle)
                    .foregroundStyle(Color("ink"))
                    .multilineTextAlignment(.leading)
                    .padding(.horizontal, UIConstant.Spacing.x2)
                    .padding(.vertical, UIConstant.Spacing.x)
                    .background(Color("evergreen-tint"))
                    .clipShape(
                        RoundedRectangle(
                            cornerRadius: UIConstant.Radius.x8,
                            style: .continuous
                        )
                    )
            }
        }
        .padding(UIConstant.Spacing.x3)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color("paper-2"))
        .clipShape(
            RoundedRectangle(
                cornerRadius: 24,
                style: .continuous
            )
        )
    }
}

#Preview {
    InterviewIntroView(
        question: "What does she love spending time on?",
        answer: "Hiking, and she's obsessed with specialty coffee"
    )
    .padding()
}
