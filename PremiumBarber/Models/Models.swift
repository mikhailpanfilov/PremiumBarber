import Foundation

// MARK: - Payment Status

enum PaymentStatus: Equatable {
    case normal
    case paymentFailed
    case noCard
}

// MARK: - Appointment

struct Appointment: Identifiable, Equatable {
    let id: UUID
    let clientName: String
    let startTime: Date
    let durationMinutes: Int
    let services: [String]
    let paymentStatus: PaymentStatus

    init(
        id: UUID = UUID(),
        clientName: String,
        startTime: Date,
        durationMinutes: Int,
        services: [String] = [],
        paymentStatus: PaymentStatus = .normal
    ) {
        self.id = id
        self.clientName = clientName
        self.startTime = startTime
        self.durationMinutes = durationMinutes
        self.services = services
        self.paymentStatus = paymentStatus
    }
}

// MARK: - Day State

enum DayState: Equatable {
    case loading
    case error
    case dayOff(message: String)
    case empty
    case appointments([Appointment])
}

// MARK: - Day Info

struct DayInfo: Identifiable, Equatable {
    let id: UUID
    let date: Date
    let state: DayState
    let appointmentCount: Int

    init(
        id: UUID = UUID(),
        date: Date,
        state: DayState,
        appointmentCount: Int
    ) {
        self.id = id
        self.date = date
        self.state = state
        self.appointmentCount = appointmentCount
    }
}
