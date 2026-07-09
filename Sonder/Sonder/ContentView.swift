//
//  ContentView.swift
//  Sonder
//
//  Created by Petar Sakotic on 7/8/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isMenuPresented = false

    var body: some View {
        NavigationStack {
            VStack(spacing: UIConstant.Spacing.x5) {
                HeaderView(
                    title: "Who's on your mind?",
                    description: "Add someone you care about, and we'll help you remember what matters to them."
                )

                Button("Add your first person") {

                }
                .buttonStyle(.primary)
            }
            .padding(.horizontal, UIConstant.Spacing.x3)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                Color("paper")
                    .ignoresSafeArea()
            )
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        isMenuPresented = true
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .foregroundStyle(Color("ink"))
                    }
                }
            }
        }
        .hamburgerMenu(isPresented: $isMenuPresented)
    }
}

#Preview {
    ContentView()
}
