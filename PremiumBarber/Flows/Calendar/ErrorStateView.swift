import SwiftUI

struct ErrorStateView: View {
    var onRetry: () -> Void = {}

    var body: some View {
        VStack(spacing: 12) {
            Text("something went wrong")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.blackTint5)

            Text("check your connection and try again")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(.blackTint500)

            Button(action: onRetry) {
                Text("try again")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.blackShade500)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 14)
                    .background(
                        Capsule()
                            .fill(.blackTint100)
                    )
            }
            .padding(.top, 12)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    ErrorStateView()
        .background(.primaryBG)
}
