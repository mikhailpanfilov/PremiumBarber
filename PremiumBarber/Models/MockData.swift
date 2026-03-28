import Foundation

enum MockData {

    // MARK: - Date Helpers

    /// Creates a date for March 2026 with the given day, hour, and minute.
    private static func marchDate(day: Int, hour: Int, minute: Int = 0) -> Date {
        var components = DateComponents()
        components.year = 2026
        components.month = 3
        components.day = day
        components.hour = hour
        components.minute = minute
        return Calendar.current.date(from: components)!
    }

    /// Creates a date for just the day (midnight) in March 2026.
    private static func marchDay(_ day: Int) -> Date {
        marchDate(day: day, hour: 0, minute: 0)
    }

    // MARK: - Tuesday March 10 (Today) — Detailed Appointments

    static let tuesdayAppointments: [Appointment] = [
        Appointment(
            clientName: "john jones jr.",
            startTime: marchDate(day: 10, hour: 13, minute: 15),
            durationMinutes: 30,
            services: ["buzz cut"],
            paymentStatus: .paymentFailed
        ),
        Appointment(
            clientName: "marcus lee",
            startTime: marchDate(day: 10, hour: 13, minute: 50),
            durationMinutes: 30,
            services: ["line up"]
        ),
        Appointment(
            clientName: "tony martinez",
            startTime: marchDate(day: 10, hour: 14, minute: 45),
            durationMinutes: 60,
            services: ["line up", "beard trim", "razor lineup"]
        ),
        Appointment(
            clientName: "james carter",
            startTime: marchDate(day: 10, hour: 15, minute: 30),
            durationMinutes: 45,
            services: ["skin fade", "beard trim"]
        ),
        Appointment(
            clientName: "chris brown",
            startTime: marchDate(day: 10, hour: 16, minute: 30),
            durationMinutes: 30,
            services: ["buzz cut"]
        ),
        Appointment(
            clientName: "david wright",
            startTime: marchDate(day: 10, hour: 17, minute: 0),
            durationMinutes: 45,
            services: ["line up", "beard trim", "razor lineup"],
            paymentStatus: .noCard
        ),
        Appointment(
            clientName: "john jones jr.",
            startTime: marchDate(day: 10, hour: 17, minute: 20),
            durationMinutes: 30,
            services: ["line up"]
        ),
        Appointment(
            clientName: "andre williams",
            startTime: marchDate(day: 10, hour: 18, minute: 0),
            durationMinutes: 30,
            services: ["beard trim"]
        ),
        Appointment(
            clientName: "kevin thomas",
            startTime: marchDate(day: 10, hour: 18, minute: 45),
            durationMinutes: 45,
            services: ["skin fade", "line up"]
        ),
        Appointment(
            clientName: "malik johnson",
            startTime: marchDate(day: 10, hour: 19, minute: 30),
            durationMinutes: 30,
            services: ["buzz cut"]
        ),
        Appointment(
            clientName: "darius green",
            startTime: marchDate(day: 10, hour: 20, minute: 0),
            durationMinutes: 30,
            services: ["line up", "beard trim"]
        ),
        Appointment(
            clientName: "ryan davis",
            startTime: marchDate(day: 10, hour: 20, minute: 45),
            durationMinutes: 30,
            services: ["razor lineup"]
        ),
    ]

    // MARK: - Saturday March 7 — 16 Appointments (Stub List)

    static let saturdayAppointments: [Appointment] = (0..<16).map { i in
        Appointment(
            clientName: "client \(i + 1)",
            startTime: marchDate(day: 7, hour: 9 + i / 2, minute: (i % 2) * 30),
            durationMinutes: 30,
            services: ["haircut"]
        )
    }

    // MARK: - Monday March 9 — 14 Appointments (Stub List)

    static let mondayAppointments: [Appointment] = (0..<14).map { i in
        Appointment(
            clientName: "client \(i + 1)",
            startTime: marchDate(day: 9, hour: 9 + i / 2, minute: (i % 2) * 30),
            durationMinutes: 30,
            services: ["haircut"]
        )
    }

    // MARK: - Wednesday March 11 — 9 Appointments (Stub List)

    static let wednesdayAppointments: [Appointment] = (0..<9).map { i in
        Appointment(
            clientName: "client \(i + 1)",
            startTime: marchDate(day: 11, hour: 10 + i / 2, minute: (i % 2) * 30),
            durationMinutes: 30,
            services: ["haircut"]
        )
    }

    // MARK: - Friday March 13 — 6 Appointments (Stub List, Future-Empty for Testing)

    static let fridayAppointments: [Appointment] = (0..<6).map { i in
        Appointment(
            clientName: "client \(i + 1)",
            startTime: marchDate(day: 13, hour: 10 + i, minute: 0),
            durationMinutes: 30,
            services: ["haircut"]
        )
    }

    // MARK: - Week Data (SA 7 – FR 13)

    static let weekDays: [DayInfo] = [
        DayInfo(
            date: marchDay(7),
            state: .appointments(saturdayAppointments),
            appointmentCount: 16
        ),
        DayInfo(
            date: marchDay(8),
            state: .dayOff(message: "enjoy your day off!"),
            appointmentCount: 0
        ),
        DayInfo(
            date: marchDay(9),
            state: .appointments(mondayAppointments),
            appointmentCount: 14
        ),
        DayInfo(
            date: marchDay(10),
            state: .appointments(tuesdayAppointments),
            appointmentCount: 12
        ),
        DayInfo(
            date: marchDay(11),
            state: .appointments(wednesdayAppointments),
            appointmentCount: 9
        ),
        DayInfo(
            date: marchDay(12),
            state: .dayOff(message: "hope it will be a good one malik"),
            appointmentCount: 0
        ),
        DayInfo(
            date: marchDay(13),
            state: .empty,
            appointmentCount: 0
        ),
    ]

    /// The "today" date used for mock purposes (Tuesday March 10, 2026 at 3:24 PM).
    static let today: Date = marchDate(day: 10, hour: 15, minute: 24)
}
