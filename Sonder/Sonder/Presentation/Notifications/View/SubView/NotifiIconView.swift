//
//  NotifiIconView.swift
//  Sonder
//
//  Created by Petar Sakotic on 7/8/26.
//

import SwiftUI

struct NotifiIconView: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color("ribbon-tint"))
                .frame(width: 72, height: 72)

            Image(systemName: "bell")
                .font(.system(size: 26))
                .foregroundStyle(Color("ribbon"))
        }
    }
}

#Preview {
    NotifiIconView()
}
