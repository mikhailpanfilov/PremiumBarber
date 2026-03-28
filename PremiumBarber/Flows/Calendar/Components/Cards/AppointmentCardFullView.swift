import SwiftUI

struct AppointmentCardFullView: View {
    let appointment: Appointment
    let startHour: Int
    var isPast: Bool = false

    /// Card height based on duration
    var cardHeight: CGFloat {
        CGFloat(appointment.durationMinutes) / 60.0 * Spacing.hourHeight
    }

    /// Vertical offset from the top of the grid
    var yOffset: CGFloat {
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: appointment.startTime)
        let minute = calendar.component(.minute, from: appointment.startTime)
        let fractionalHour = Double(hour - startHour) + Double(minute) / 60.0
        return CGFloat(fractionalHour) * Spacing.hourHeight
    }

    private var timeComponents: (time: String, period: String) {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm"
        let time = formatter.string(from: appointment.startTime)
        let periodFormatter = DateFormatter()
        periodFormatter.dateFormat = "a"
        periodFormatter.amSymbol = "am"
        periodFormatter.pmSymbol = "pm"
        let period = periodFormatter.string(from: appointment.startTime).lowercased()
        return (time, period)
    }

    private var servicesText: String {
        appointment.services.joined(separator: " · ")
    }

    private var isCompact: Bool {
        appointment.durationMinutes <= 30
    }

    private var isUltraCompact: Bool {
        appointment.durationMinutes < 20
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            // name + inline badge (compact) + time
            HStack(alignment: .firstTextBaseline) {
                Text(appointment.clientName)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(isPast ? .blackShade50 : .greyTint25)
                    .lineLimit(1)
                    .truncationMode(.tail)

                if isCompact, appointment.paymentStatus != .normal {
                    paymentBadge
                }

                Spacer(minLength: 8)

                HStack(alignment: .firstTextBaseline, spacing: 0) {
                    Text(timeComponents.time)
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(isPast ? .blackShade150 : .greyTint400)
                    Text(" \(timeComponents.period)")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(isPast ? .blackShade150 : .greyShade150)
                }
            }

            // services (hidden when ultra-compact)
            if !isUltraCompact, !appointment.services.isEmpty {
                Text(servicesText)
                    .font(.system(size: 10, weight: .semibold))
                    .kerning(0.8)
                    .foregroundStyle(.blackTint900)
                    .lineLimit(2)
            }

            if !isCompact {
                Spacer(minLength: 0)

                // payment badge (inside card, bottom-left)
                if appointment.paymentStatus != .normal {
                    paymentBadge
                }
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(minHeight: cardHeight - Spacing.cardVerticalGap, alignment: .topLeading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.greyShade500)
        )
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private var paymentBadge: some View {
        let isFailure = appointment.paymentStatus == .paymentFailed
        let badgeText = isFailure ? "payment failed" : "no card"

        Text(badgeText)
            .font(.system(size: 10, weight: .bold))
            .kerning(0.1)
            .foregroundStyle(.red600)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .overlay(
                RoundedRectangle(cornerRadius: 100)
                    .inset(by: 0.25)
                    .stroke(.red600, lineWidth: 0.5)
            )
    }
}

// MARK: - Previews

#Preview("Full - Payment failed") {
    AppointmentCardFullView(
        appointment: MockData.tuesdayAppointments[0],
        startHour: 13
    )
    .padding()
    .background(.primaryBG)
}

#Preview("Full - Long services") {
    AppointmentCardFullView(
        appointment: MockData.tuesdayAppointments[2],
        startHour: 14
    )
    .padding()
    .background(.primaryBG)
}

#Preview("Full - No card badge") {
    AppointmentCardFullView(
        appointment: MockData.tuesdayAppointments[5],
        startHour: 17
    )
    .padding()
    .background(.primaryBG)
}

#Preview("Full - Normal card") {
    AppointmentCardFullView(
        appointment: MockData.tuesdayAppointments[3],
        startHour: 15
    )
    .padding()
    .background(.primaryBG)
}
