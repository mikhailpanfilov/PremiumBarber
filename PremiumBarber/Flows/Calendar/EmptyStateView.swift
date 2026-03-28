import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        HStack(spacing: 8) {
            Image(.noBookingsIcon)
                .resizedImage(width: 16, height: 16)
                .foregroundStyle(.blackTint450)

            Text("nothing booked yet")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(.blackTint450)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
    }
}

#Preview {
    EmptyStateView()
        .background(.primaryBG)
}
