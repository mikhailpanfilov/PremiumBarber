import SwiftUI

struct CalendarScreen: View {
    let days: [DayInfo]
    let todayDate: Date
    let todayIndex: Int

    @State private var selectedDay: DayInfo
    @State private var isLoading: Bool

    init(
        days: [DayInfo] = MockData.weekDays,
        todayDate: Date = MockData.today,
        todayIndex: Int = 3,
        initialDayIndex: Int? = nil,
        skipLoading: Bool = false
    ) {
        self.days = days
        self.todayDate = todayDate
        self.todayIndex = todayIndex
        let startIndex = initialDayIndex ?? todayIndex
        _selectedDay = State(initialValue: days[startIndex])
        _isLoading = State(initialValue: !skipLoading)
    }

    private var isToday: Bool {
        Calendar.current.isDate(selectedDay.date, inSameDayAs: todayDate)
    }

    private var monthName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM"
        return formatter.string(from: selectedDay.date).lowercased()
    }

    var body: some View {
        ZStack {
            Color.primaryBG.ignoresSafeArea()

            if isLoading {
                LoadingSkeletonView()
                    .transition(.opacity)
            } else {
                mainContent
                    .transition(.opacity)
            }
        }
        .onAppear {
            // simulate loading → content transition
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    isLoading = false
                }
            }
        }
    }

    // MARK: - Main Content

    private var mainContent: some View {
        VStack(spacing: 0) {
            // header + day strip (hidden during error)
            if case .error = selectedDay.state {
                // no header/strip for error
            } else {
                CalendarHeaderView(
                    monthName: monthName,
                    isShowingFutureDate: !isToday,
                    onTodayTap: scrollToToday
                )
                .padding(.bottom, 16)

                DayStripView(
                    days: days,
                    selectedDay: $selectedDay,
                    todayIndex: todayIndex
                )
                .padding(.bottom, 20)
            }

            // content area based on selected day state
            dayContent
        }
    }

    // MARK: - Day Content Switching

    @ViewBuilder
    private var dayContent: some View {
        switch selectedDay.state {
        case .loading:
            LoadingSkeletonView()

        case .error:
            ErrorStateView(onRetry: {
                // reload mock
            })

        case .dayOff(let message):
            let msg = message.isEmpty ? "enjoy your day off!" : message
            DayOffStateView(message: msg)

        case .empty:
            ScrollView {
                EmptyStateView()
                TimeGridView(
                    startHour: 9,
                    endHour: 17,
                    isToday: isToday,
                    currentTime: todayDate
                ) {
                    AnyView(
                        EmptyView()
                    )
                }
                .padding(.bottom, 140)
            }

        case .appointments(let appointments):
            ScrollView {
                TimeGridView(
                    startHour: startHour(for: appointments),
                    endHour: endHour(for: appointments),
                    isToday: isToday,
                    currentTime: todayDate
                ) {
                    AnyView(
                        AppointmentsGridView(
                            appointments: appointments,
                            startHour: startHour(for: appointments),
                            isToday: isToday,
                            currentTime: todayDate
                        )
                    )
                }
                .padding(.bottom, 140)
            }
        }
    }

    // MARK: - Actions

    private func scrollToToday() {
        withAnimation(.easeInOut(duration: 0.2)) {
            selectedDay = days[todayIndex]
        }
    }

    // MARK: - Hour Range Helpers

    private func startHour(for appointments: [Appointment]) -> Int {
        let calendar = Calendar.current
        let earliest = appointments.map { calendar.component(.hour, from: $0.startTime) }.min() ?? 9
        return max(earliest - 1, 0)
    }

    private func endHour(for appointments: [Appointment]) -> Int {
        let calendar = Calendar.current
        let latest = appointments.map {
            let hour = calendar.component(.hour, from: $0.startTime)
            let minute = calendar.component(.minute, from: $0.startTime)
            return hour + (minute + $0.durationMinutes > 60 ? 2 : 1)
        }.max() ?? 21
        return min(latest + 1, 24)
    }
}

// MARK: - Preview

#Preview("Loading → Today") {
    CalendarScreen()
}

#Preview("Today — appointments (no loading)") {
    CalendarScreen(skipLoading: true)
}

#Preview("Future empty — FR 13") {
    CalendarScreen(initialDayIndex: 6, skipLoading: true)
}

#Preview("Day off — TH 12") {
    CalendarScreen(initialDayIndex: 5, skipLoading: true)
}

#Preview("Today day off — SU 8") {
    CalendarScreen(initialDayIndex: 1, skipLoading: true)
}
