import SwiftUI

struct DayStripView: View {
    let days: [DayInfo]
    @Binding var selectedDay: DayInfo
    let todayIndex: Int

    private let calendar = Calendar.current

    var body: some View {
        HStack(spacing: 4) {
            ForEach(Array(days.enumerated()), id: \.element.id) { index, day in
                DayCellView(
                    day: day,
                    isSelected: day.id == selectedDay.id,
                    isToday: index == todayIndex,
                    isPast: index < todayIndex
                )
                .onTapGesture {
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    selectedDay = day
                }
            }
        }
        .padding(.horizontal, Spacing.horizontalPadding)
    }
}

// MARK: - Day Cell

private struct DayCellView: View {
    let day: DayInfo
    let isSelected: Bool
    let isToday: Bool
    let isPast: Bool

    private let calendar = Calendar.current

    private var dayAbbreviation: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEEE"
        let single = formatter.string(from: day.date).uppercased()
        // two-letter abbreviations to match design
        let weekday = calendar.component(.weekday, from: day.date)
        switch weekday {
        case 1: return "SU"
        case 2: return "MO"
        case 3: return "TU"
        case 4: return "WE"
        case 5: return "TH"
        case 6: return "FR"
        case 7: return "SA"
        default: return single
        }
    }

    private var dayNumber: String {
        "\(calendar.component(.day, from: day.date))"
    }

    private var isDayOff: Bool {
        if case .dayOff = day.state { return true }
        return false
    }

    var body: some View {
        VStack(spacing: 6) {
            // day abbreviation
            Text(dayAbbreviation)
                .font(.system(size: 9, weight: .medium))
                .foregroundStyle(isPast ? .blackShade200 : .blackTint25)

            // day number
            Text(dayNumber)
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(isPast ? .blackShade200 : .blackTint25)

            // bottom indicator: count, moon, or empty space
            bottomIndicator
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(.primaryBG)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .inset(by: 0.6)
                .stroke(
                    isSelected ? .primaryOutline : Color.clear,
                    lineWidth: 1.2
                )
        )
    }

    @ViewBuilder
    private var bottomIndicator: some View {
        if isDayOff {
            Image(.calendarMoonIcon)
                .resizedImage(width: 10, height: 10)
                .font(.system(size: 10))
                .foregroundStyle(isPast ? .blackShade300 : .blackTint500)
        } else if day.appointmentCount > 0 {
            Text("\(day.appointmentCount)")
                .font(.system(size: 9, weight: .medium))
                .foregroundStyle(isPast ? .blackShade300 : .blackTint500)
        } else {
            // reserve space for alignment
            Text(" ")
                .font(.system(size: 9, weight: .medium))
        }
    }
}

// MARK: - Preview

#Preview {
    DayStripView(
        days: MockData.weekDays,
        selectedDay: .constant(MockData.weekDays[3]),
        todayIndex: 3
    )
    .background(.primaryBG)
}
