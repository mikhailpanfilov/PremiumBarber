import SwiftUI

struct LoadingSkeletonView: View {
    @State private var shimmerPhase: CGFloat = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // header row: month pill + chevron circle
            headerSkeleton
                .padding(.bottom, 20)

            // day strip row
            dayStripSkeleton
                .padding(.bottom, 16)

            // time label 1 (no card)
            timeLabelSkeleton
                .padding(.bottom, 30)
            Spacer().frame(height: Spacing.hourHeight - 18)

            // time label 2 + card 1
            timeLabelSkeleton

            cardSkeleton(titleWidth: 69, subtitleWidth: 104, timeWidth: 52)
                .offset(y: -85)
                .padding(.bottom, 20)
            Spacer().frame(height: Spacing.hourHeight - 120 - 18)
            
            // time label 3 + card 2
            timeLabelSkeleton
            
            cardSkeleton(titleWidth: 75, subtitleWidth: 85, timeWidth: 52)
                .offset(y: -10)
                .padding(.bottom, 30)
            Spacer().frame(height: Spacing.hourHeight - 120 - 18)
            
            // time label 4 + card 3
            timeLabelSkeleton
            
            cardSkeleton(titleWidth: 87, subtitleWidth: 69, timeWidth: 52, height: 140)
                .offset(y: -8)
            Spacer()
        }
        .padding(.horizontal, Spacing.horizontalPadding)
        .background(.primaryBG)
        .onAppear {
            withAnimation(
                .linear(duration: 1.8)
                .repeatForever(autoreverses: false)
            ) {
                shimmerPhase = 1
            }
        }
        .environment(\.shimmerPhase, shimmerPhase)
    }

    // MARK: - Header Skeleton

    private var headerSkeleton: some View {
        HStack {
            SkeletonShape(width: 94, height: 36, radius: 100)
            Spacer()
            SkeletonShape(width: 40, height: 40, radius: 20)
        }
    }

    // MARK: - Day Strip Skeleton

    private var dayStripSkeleton: some View {
        HStack(spacing: 4) {
            ForEach(0..<7, id: \.self) { index in
                RoundedRectangle(cornerRadius: 10)
                    .fill(index == 3 ? .blackShade425 : .blackShade475)
                    .frame(height: 68)
                    .frame(maxWidth: .infinity)
            }
        }
    }

    // MARK: - Time Label Skeleton

    private var timeLabelSkeleton: some View {
        SkeletonShape(width: 40, height: 18, radius: 100, color: .blackShade475)
    }

    // MARK: - Card Skeleton

    private func cardSkeleton(
        titleWidth: CGFloat,
        subtitleWidth: CGFloat,
        timeWidth: CGFloat,
        height: CGFloat = 104
    ) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 8) {
                    SkeletonShape(width: titleWidth, height: 16, radius: 100, color: .blackShade425)
                    SkeletonShape(width: subtitleWidth, height: 14, radius: 100, color: .blackShade425)
                }
                Spacer()
                SkeletonShape(width: timeWidth, height: 14, radius: 100, color: .blackShade425)
            }
            .padding(Spacing.cardPadding)

            Spacer(minLength: 0)
        }
        .frame(height: height)
        .background(
            RoundedRectangle(cornerRadius: Spacing.cardCornerRadius)
                .fill(.blackShade475)
        )
        .padding(.leading, 48)
    }
}

// MARK: - Shimmer Environment Key

private struct ShimmerPhaseKey: EnvironmentKey {
    static let defaultValue: CGFloat = 0
}

extension EnvironmentValues {
    var shimmerPhase: CGFloat {
        get { self[ShimmerPhaseKey.self] }
        set { self[ShimmerPhaseKey.self] = newValue }
    }
}

// MARK: - Skeleton Shape Helper

private struct SkeletonShape: View {
    let width: CGFloat
    let height: CGFloat
    let radius: CGFloat
    var color: Color = .blackShade425

    @Environment(\.shimmerPhase) private var phase

    var body: some View {
        RoundedRectangle(cornerRadius: radius)
            .fill(color)
            .overlay(
                GeometryReader { geo in
                    let shimmerWidth = geo.size.width * 1.5
                    LinearGradient(
                        stops: [
                            .init(color: .clear, location: 0),
                            .init(color: Color.white.opacity(0.06), location: 0.4),
                            .init(color: Color.white.opacity(0.1), location: 0.5),
                            .init(color: Color.white.opacity(0.06), location: 0.6),
                            .init(color: .clear, location: 1),
                        ],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .frame(width: shimmerWidth)
                    .offset(x: -shimmerWidth + phase * (geo.size.width + shimmerWidth))
                }
            )
            .clipShape(RoundedRectangle(cornerRadius: radius))
            .frame(width: width, height: height)
    }
}

// MARK: - Preview

#Preview {
    LoadingSkeletonView()
}
