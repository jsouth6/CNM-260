import SwiftUI

struct RaceDetailView: View {
    let race: Race

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                raceHeroHeader
                    .padding(.bottom, 20)
                raceInfoCards
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                if race.status == .completed {
                    resultsSection
                        .padding(.horizontal)
                } else {
                    upcomingInfo
                        .padding(.horizontal)
                }
            }
            .padding(.bottom, 32)
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
        .navigationTitle(race.shortName)
    }

    // MARK: - Hero Header

    private var raceHeroHeader: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [Color(hex: "1a1a2e"), Color(hex: "16213e"), Color(hex: "0f3460")],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
            .frame(height: 220)

            // Background round number
            Text("R\(race.round)")
                .font(.system(size: 120, weight: .black))
                .foregroundStyle(.white.opacity(0.06))
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 20)

            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Text("Round \(race.round)")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.7))
                    TrackTypeBadge(type: race.trackType)
                    StatusBadge(status: race.status)
                }
                Text(race.name)
                    .font(.title2.weight(.bold))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                Label("\(race.city), \(race.country)", systemImage: "mappin.circle.fill")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.8))

                if race.status == .completed, let winner = race.results.first {
                    HStack(spacing: 8) {
                        Image(systemName: "trophy.fill")
                            .foregroundStyle(Color(hex: "FFD700"))
                        Text(winner.driverName)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white)
                        Text("#\(winner.driverNumber)")
                            .font(.caption)
                            .foregroundStyle(.white.opacity(0.7))
                    }
                    .padding(.top, 4)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 20)
        }
    }

    // MARK: - Info Cards

    private var raceInfoCards: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            InfoCard(label: "Laps", value: "\(race.laps)", icon: "arrow.clockwise", color: .blue)
            InfoCard(label: "Distance", value: "\(Int(race.distanceMiles)) mi", icon: "road.lanes", color: .green)
            InfoCard(label: "Lap Length", value: "\(race.trackLength) mi", icon: "oval", color: .orange)
            InfoCard(label: "Track", value: race.trackType.display, icon: race.trackType.icon, color: race.trackType.color)
            InfoCard(label: "Weather", value: race.weather.components(separatedBy: ",").first ?? race.weather, icon: "cloud.sun.fill", color: .cyan)
            if race.status == .completed {
                InfoCard(label: "Winner", value: race.results.first?.driverNumber ?? "-", icon: "trophy.fill", color: Color(hex: "FFD700"))
            }
        }
    }

    // MARK: - Results Table

    private var resultsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Race Results")
                .font(.headline)

            VStack(spacing: 0) {
                // Header
                HStack {
                    Text("POS").frame(width: 36, alignment: .center)
                    Text("NO").frame(width: 30, alignment: .center)
                    Text("Driver").frame(maxWidth: .infinity, alignment: .leading)
                    Text("GAP").frame(width: 80, alignment: .trailing)
                    Text("PTS").frame(width: 40, alignment: .trailing)
                }
                .font(.caption2.weight(.bold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color(.tertiarySystemGroupedBackground))

                ForEach(race.results) { result in
                    RaceResultRow(result: result)
                    if result.id != race.results.last?.id {
                        Divider().padding(.leading, 14)
                    }
                }
            }
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14))
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }

    // MARK: - Upcoming Info

    private var upcomingInfo: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Track Information")
                .font(.headline)

            VStack(spacing: 12) {
                InfoRow(label: "Track Name", value: race.trackName)
                InfoRow(label: "Track Type", value: race.trackType.display)
                InfoRow(label: "Race Laps", value: "\(race.laps)")
                InfoRow(label: "Race Distance", value: "\(String(format: "%.1f", race.distanceMiles)) miles")
                InfoRow(label: "Lap Length", value: "\(race.trackLength) miles")
            }
            .padding(16)
            .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14))

            Text("Results will be available after the race.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .center)
                .padding(.top, 8)
        }
    }
}

struct RaceResultRow: View {
    let result: RaceResult

    var body: some View {
        HStack {
            Text(result.position <= 20 && result.status == "Running" ? "\(result.position)" : "DNF")
                .font(.subheadline.weight(.bold))
                .foregroundStyle(result.positionColor)
                .frame(width: 36, alignment: .center)

            Text(result.driverNumber)
                .font(.caption.weight(.bold))
                .foregroundStyle(.white)
                .frame(width: 24, height: 20)
                .background(Color(hex: "CC0000"), in: RoundedRectangle(cornerRadius: 4))
                .frame(width: 30, alignment: .center)

            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 4) {
                    Text(result.driverName)
                        .font(.subheadline.weight(.medium))
                    if result.fastestLap {
                        Image(systemName: "bolt.fill")
                            .font(.caption2)
                            .foregroundStyle(.purple)
                    }
                }
                Text(result.teamName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Text(result.timeOrGap)
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
                .frame(width: 80, alignment: .trailing)

            Text("\(Int(result.points))")
                .font(.subheadline.weight(.bold))
                .foregroundStyle(.green)
                .frame(width: 40, alignment: .trailing)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
    }
}

struct InfoCard: View {
    let label: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.body)
                .foregroundStyle(color)
            Text(value)
                .font(.subheadline.weight(.bold))
                .multilineTextAlignment(.center)
            Text(label)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 12))
    }
}

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .font(.subheadline.weight(.semibold))
        }
    }
}
