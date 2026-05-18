import SwiftUI

struct DriverDetailView: View {
    let driver: Driver
    let standing: Int

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                heroHeader
                    .padding(.bottom, 20)
                statsGrid
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                recentResultsSection
                    .padding(.horizontal)
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Hero Header

    private var heroHeader: some View {
        ZStack(alignment: .bottomLeading) {
            Rectangle()
                .fill(
                    LinearGradient(
                        colors: [driver.teamColor, driver.teamColor.opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 200)

            // Background car number
            Text(driver.number)
                .font(.system(size: 160, weight: .black))
                .foregroundStyle(.white.opacity(0.12))
                .offset(x: 160, y: 20)

            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .bottom, spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(driver.flagEmoji + " " + driver.nationality)
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.85))
                        Text(driver.firstName)
                            .font(.title2.weight(.light))
                            .foregroundStyle(.white)
                        Text(driver.lastName)
                            .font(.largeTitle.weight(.black))
                            .foregroundStyle(.white)
                    }
                    Spacer()
                    VStack(spacing: 4) {
                        Text("#\(standing)")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.white.opacity(0.85))
                        Text("\(Int(driver.stats.points))")
                            .font(.title.weight(.black).monospacedDigit())
                            .foregroundStyle(.white)
                        Text("POINTS")
                            .font(.caption2.weight(.semibold))
                            .foregroundStyle(.white.opacity(0.85))
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)

                // Car number pill
                HStack(spacing: 0) {
                    Text("No.")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.white.opacity(0.7))
                    Text(driver.number)
                        .font(.title3.weight(.black))
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .background(.white.opacity(0.2), in: Capsule())
                .padding(.leading, 20)
                .padding(.bottom, 16)
            }
        }
    }

    // MARK: - Stats Grid

    private var statsGrid: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("2025 Season Stats")
                .font(.headline)

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible()),
            ], spacing: 12) {
                StatCard(title: "Wins", value: "\(driver.stats.wins)", icon: "trophy.fill", color: Color(hex: "FFD700"))
                StatCard(title: "Podiums", value: "\(driver.stats.podiums)", icon: "medal.fill", color: .orange)
                StatCard(title: "Poles", value: "\(driver.stats.poles)", icon: "flag.fill", color: .red)
                StatCard(title: "Laps Led", value: "\(driver.stats.lapsLed)", icon: "arrow.clockwise", color: .green)
                StatCard(title: "Starts", value: "\(driver.stats.starts)", icon: "flag.checkered", color: .blue)
                StatCard(title: "Best Finish", value: "\(driver.stats.bestFinish)\(ordinalSuffix(driver.stats.bestFinish))", icon: "star.fill", color: .purple)
                StatCard(title: "DNFs", value: "\(driver.stats.dnfs)", icon: "xmark.circle.fill", color: .red)
                StatCard(title: "Avg Finish", value: String(format: "%.1f", driver.stats.avgFinish), icon: "chart.bar.fill", color: .cyan)
            }
        }
    }

    // MARK: - Recent Results

    private var recentResultsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Results")
                .font(.headline)

            VStack(spacing: 8) {
                ForEach(driver.recentResults) { result in
                    HStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(result.positionColor.opacity(0.2))
                                .frame(width: 44, height: 36)
                            Text(result.positionDisplay)
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle(result.positionColor)
                        }

                        VStack(alignment: .leading, spacing: 2) {
                            Text(result.raceName)
                                .font(.subheadline.weight(.semibold))
                            Text("Started \(result.startingPosition)\(ordinalSuffix(result.startingPosition))")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Text("+\(Int(result.points)) pts")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(.green)
                    }
                    .padding(12)
                    .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
                }
            }
        }
        .padding(.bottom, 20)
    }

    private func ordinalSuffix(_ n: Int) -> String {
        switch n {
        case 1: return "st"
        case 2: return "nd"
        case 3: return "rd"
        default: return "th"
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(color)
            Text(value)
                .font(.title2.weight(.black).monospacedDigit())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14))
    }
}
