import SwiftUI

struct CurrentTimeIndicatorView: View {
    let currentTime: Date

    private var timeString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mma"
        formatter.amSymbol = "am"
        formatter.pmSymbol = "pm"
        return formatter.string(from: currentTime).lowercased()
    }

    var body: some View {
        HStack(spacing: 0) {
            // time pill
            Text(timeString)
                .font(.system(size: 10, weight: .semibold))
                .foregroundStyle(.primary900)
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .background(
                    Capsule()
                        .fill(.primary300)
                )

            // green line extending to the right edge
            Rectangle()
                .fill(.primary300)
                .frame(height: 2)
        }
    }

    /// Calculates the vertical offset (in points) for this indicator
    /// relative to the start hour of the time grid.
    /// - Parameters:
    ///   - startHour: The first hour displayed on the grid (e.g. 9 for 9 AM).
    /// - Returns: Y offset in points from the top of the grid.
    static func yOffset(for time: Date, startHour: Int) -> CGFloat {
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: time)
        let minute = calendar.component(.minute, from: time)
        let fractionalHour = Double(hour - startHour) + Double(minute) / 60.0
        return CGFloat(fractionalHour) * Spacing.hourHeight
    }
}

#Preview {
    ZStack(alignment: .topLeading) {
        Color.primaryBG
            .frame(height: 300)

        CurrentTimeIndicatorView(
            currentTime: MockData.today
        )
        .padding(.leading, Spacing.horizontalPadding)
        .offset(y: 100)
    }
}
