import SwiftUI

struct TimeGridView: View {
    let startHour: Int
    let endHour: Int
    let isToday: Bool
    let currentTime: Date
    @ViewBuilder let cardContent: () -> AnyView

    init(
        startHour: Int = 9,
        endHour: Int = 21,
        isToday: Bool = false,
        currentTime: Date = Date(),
        @ViewBuilder cardContent: @escaping () -> AnyView = { AnyView(EmptyView()) }
    ) {
        self.startHour = startHour
        self.endHour = endHour
        self.isToday = isToday
        self.currentTime = currentTime
        self.cardContent = cardContent
    }

    /// Width reserved for time labels on the left
    static let timeLabelWidth: CGFloat = 60

    /// Total number of hour rows (inclusive of endHour line)
    private var hourCount: Int { endHour - startHour + 1 }

    /// Total height of the grid content
    var totalHeight: CGFloat {
        CGFloat(endHour - startHour) * Spacing.hourHeight
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            // hour lines and labels
            ForEach(0..<hourCount, id: \.self) { index in
                let hour = startHour + index
                HourRowView(hour: hour)
                    .offset(y: CGFloat(index) * Spacing.hourHeight)
            }

            // appointment card content area
            cardContent()
                .padding(.leading, Self.timeLabelWidth)

            // current time indicator (today only)
            if isToday {
                CurrentTimeIndicatorView(currentTime: currentTime)
                    .padding(.horizontal, -16)
                    .offset(y: CurrentTimeIndicatorView.yOffset(
                        for: currentTime,
                        startHour: startHour
                    ))
            }
        }
        .frame(height: totalHeight, alignment: .topLeading)
        .padding(.top, 10)
        .padding(.horizontal, Spacing.horizontalPadding)
    }
}

// MARK: - Hour Row

private struct HourRowView: View {
    let hour: Int

    private var hourText: String {
        let h = hour % 12
        let displayHour = h == 0 ? 12 : h
        return "\(displayHour)"
    }

    private var periodText: String {
        hour < 12 ? " am" : " pm"
    }

    var body: some View {
        HStack(alignment: .top, spacing: -8) {
            // time label: number + am/pm
            HStack(spacing: 4) {
                Text(hourText)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.greyTint150)
                Text(periodText)
                    .font(.system(size: 12, weight: .medium))
                    .foregroundStyle(.blackShade50)
                    .offset(y: 2)
            }
            .frame(width: TimeGridView.timeLabelWidth, alignment: .leading)
            .offset(y: -10)

            // dashed line
            DashedLine()
                .stroke(
                    .primaryLine,
                    style: StrokeStyle(lineWidth: 1, dash: [4, 4])
                )
                .frame(height: 1)
        }
    }
}

// MARK: - Dashed Line Shape

private struct DashedLine: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: 0, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        return path
    }
}

// MARK: - Preview

#Preview("Empty grid — today") {
    ScrollView {
        TimeGridView(
            startHour: 9,
            endHour: 21,
            isToday: true,
            currentTime: MockData.today
        )
    }
    .background(.primaryBG)
}

#Preview("Grid — not today") {
    ScrollView {
        TimeGridView(
            startHour: 9,
            endHour: 21,
            isToday: false
        )
    }
    .background(.primaryBG)
}
