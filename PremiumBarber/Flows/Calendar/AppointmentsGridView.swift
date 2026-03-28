import SwiftUI

struct AppointmentsGridView: View {
    let appointments: [Appointment]
    let startHour: Int
    var isToday: Bool = false
    var currentTime: Date = Date()

    private var layoutItems: [LayoutItem] {
        computeLayout(appointments)
    }

    var body: some View {
        GeometryReader { geo in
            let availableWidth = geo.size.width

            ForEach(layoutItems) { item in
                let gap: CGFloat = item.totalColumns > 1 ? 4 : 0
                let cardWidth = availableWidth * item.widthFraction - gap
                let xOffset = availableWidth * item.xFraction + (item.column > 0 ? gap : 0)
                let cardHeight = CGFloat(item.appointment.durationMinutes) / 60.0 * Spacing.hourHeight

                let isPast = isToday && item.appointment.startTime < currentTime

                Group {
                    if item.totalColumns == 1 {
                        AppointmentCardFullView(
                            appointment: item.appointment,
                            startHour: startHour,
                            isPast: isPast
                        )
                    } else {
                        AppointmentCardHalfView(
                            appointment: item.appointment,
                            startHour: startHour,
                            isPast: isPast
                        )
                    }
                }
                .frame(width: cardWidth, height: cardHeight, alignment: .topLeading)
                .clipped()
                .offset(
                    x: xOffset,
                    y: yOffset(for: item.appointment)
                )
            }
        }
    }

    // MARK: - Vertical positioning

    private func yOffset(for appointment: Appointment) -> CGFloat {
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: appointment.startTime)
        let minute = calendar.component(.minute, from: appointment.startTime)
        let fractionalHour = Double(hour - startHour) + Double(minute) / 60.0
        return CGFloat(fractionalHour) * Spacing.hourHeight
    }

    // MARK: - Overlap layout computation

    private func computeLayout(_ appointments: [Appointment]) -> [LayoutItem] {
        guard !appointments.isEmpty else { return [] }

        let calendar = Calendar.current
        let sorted = appointments.sorted { $0.startTime < $1.startTime }

        // build overlap groups — appointments that form a connected chain of overlaps
        var groups: [[Appointment]] = []
        var currentGroup: [Appointment] = []

        for appt in sorted {
            if currentGroup.isEmpty {
                currentGroup.append(appt)
            } else {
                // check if this appointment overlaps with any in the current group
                let groupEnd = currentGroup.map { endTime(for: $0, calendar: calendar) }.max()!
                if appt.startTime < groupEnd {
                    currentGroup.append(appt)
                } else {
                    groups.append(currentGroup)
                    currentGroup = [appt]
                }
            }
        }
        if !currentGroup.isEmpty {
            groups.append(currentGroup)
        }

        // assign columns within each group
        var items: [LayoutItem] = []
        for group in groups {
            let columnCount = group.count > 1 ? group.count : 1

            // assign columns greedily: earliest-ending available column
            var columnEnds: [Date] = Array(repeating: .distantPast, count: columnCount)

            for appt in group {
                // find the first column where this appointment fits
                var assignedColumn = 0
                for col in 0..<columnCount {
                    if appt.startTime >= columnEnds[col] {
                        assignedColumn = col
                        break
                    }
                }
                columnEnds[assignedColumn] = endTime(for: appt, calendar: calendar)

                let widthFraction: CGFloat
                let xFraction: CGFloat

                if columnCount == 1 {
                    widthFraction = 1.0
                    xFraction = 0.0
                } else {
                    // split evenly across columns
                    widthFraction = 1.0 / CGFloat(columnCount)
                    xFraction = CGFloat(assignedColumn) * widthFraction
                }

                items.append(LayoutItem(
                    appointment: appt,
                    column: assignedColumn,
                    totalColumns: columnCount,
                    widthFraction: widthFraction,
                    xFraction: xFraction
                ))
            }
        }

        return items
    }

    private func endTime(for appointment: Appointment, calendar: Calendar) -> Date {
        calendar.date(
            byAdding: .minute,
            value: appointment.durationMinutes,
            to: appointment.startTime
        ) ?? appointment.startTime
    }
}

// MARK: - Layout Item

private struct LayoutItem: Identifiable {
    let appointment: Appointment
    let column: Int
    let totalColumns: Int
    let widthFraction: CGFloat
    let xFraction: CGFloat

    var id: UUID { appointment.id }
}

// MARK: - Preview

#Preview("Tuesday appointments") {
    ScrollView {
        ZStack(alignment: .topLeading) {
            // time grid background lines
            TimeGridView(
                startHour: 13,
                endHour: 21,
                isToday: true,
                currentTime: MockData.today
            )

            // appointment cards
            AppointmentsGridView(
                appointments: MockData.tuesdayAppointments,
                startHour: 13,
                isToday: true,
                currentTime: MockData.today
            )
            .padding(.leading, TimeGridView.timeLabelWidth + Spacing.horizontalPadding)
            .padding(.trailing, Spacing.horizontalPadding)
        }
    }
    .background(.primaryBG)
}
