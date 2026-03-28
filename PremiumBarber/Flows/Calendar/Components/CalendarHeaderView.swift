import SwiftUI

struct CalendarHeaderView: View {
    let monthName: String
    let isShowingFutureDate: Bool
    var onTodayTap: () -> Void = {}
    var onChevronTap: () -> Void = {}

    var body: some View {
        HStack(alignment: .center) {
            Text(monthName.lowercased())
                .font(.system(size: 32, weight: .bold))
                .foregroundStyle(.blackTint5)

            Spacer()

            if isShowingFutureDate {
                Button(action: onTodayTap) {
                    Text("today")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(.greyTint25)
                        .padding(.horizontal, 16)
                }
                .frame(maxHeight: 40)
                .glassEffect()
            }

            Button(action: onChevronTap) {
                Image(.chevronDownIcon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 18, height: 18)
                    .foregroundStyle(.greyTint25)
                    
            }
            .frame(width: 40, height: 40)
            .glassEffect()
        }
        .padding(.horizontal, Spacing.horizontalPadding)
    }
}

#Preview("Today — no pill") {
    CalendarHeaderView(
        monthName: "march",
        isShowingFutureDate: false
    )
    .background(.primaryBG)
}

#Preview("Future — with today pill") {
    CalendarHeaderView(
        monthName: "march",
        isShowingFutureDate: true
    )
    .padding()
    .background(.primaryBG)
}
