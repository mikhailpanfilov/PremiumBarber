import SwiftUI

struct DayOffStateView: View {
    let message: String
    var onUpdateHours: () -> Void = {}

    var body: some View {
        VStack(spacing: 12) {
            Text("day off")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.blackTint5)

            Text(message)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(.blackTint500)

            Button(action: onUpdateHours) {
                Text("update hours")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.greyTint25)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 14)
                    .background(
                        Capsule()
                            .fill(.greyShade400)
                    )
            }
            .padding(.top, 12)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview("Today day off") {
    DayOffStateView(message: "enjoy your day off!")
        .background(.primaryBG)
}

#Preview("Future day off") {
    DayOffStateView(message: "hope it will be a good one malik")
        .background(.primaryBG)
}
