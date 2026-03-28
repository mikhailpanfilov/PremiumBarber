//
//  EmptyTabView.swift
//  PremiumBarber
//
//  Created by Mikhail Panfilov on 3/28/26.
//

import SwiftUI

struct EmptyTabView: View {

    var body: some View {
        ZStack {
            Color.primaryBG.ignoresSafeArea()
            
            Text("soon...")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.blackTint5)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    EmptyTabView()
}
