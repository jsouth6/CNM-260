import SwiftUI

struct ScheduleView: View {
    @StateObject private var vm = ScheduleViewModel()
    @State private var selectedRace: Race?
    @State private var showCompleted = true

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 20) {
                        if let next = vm.nextRace {
                            nextRaceBanner(next)
                                .padding(.horizontal)
                        }
                        upcomingSection
                        if showCompleted {
                            completedSection
                        }
                    }
                    .padding(.top, 12)
                    .padding(.bottom, 32)
                }
            }
            .navigationTitle("2025 Schedule")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(showCompleted ? "Hide Results" : "Show Results") {
                        withAnimation { showCompleted.toggle() }
                    }
                    .font(.subheadline)
                    .tint(.red)
                }
            }
            .navigationDestination(item: $selectedRace) { race in
                RaceDetailView(race: race)
            }
        }
        .onAppear { vm.load() }
    }

    // MARK: - Next Race Banner

    private func nextRaceBanner(_ race: Race) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("NEXT RACE")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white.opacity(0.75))
                Spacer()
                if let days = vm.daysUntilNextRace {
                    Text(days == 0 ? "Today!" : "In \(days) days")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(.white.opacity(0.2), in: Capsule())
                }
            }
            Text(race.name)
                .font(.title3.weight(.bold))
                .foregroundStyle(.white)
            HStack(spacing: 16) {
                Label(race.city + ", " + race.country, systemImage: "mappin.circle.fill")
                Label(vm.formattedDate(race.date), systemImage: "calendar")
            }
            .font(.subheadline)
            .foregroundStyle(.white.opacity(0.85))

            HStack(spacing: 12) {
                Label(race.trackType.display, systemImage: race.trackType.icon)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.75))
                Label("\(race.laps) laps · \(String(format: "%.1f", race.distanceMiles)) mi", systemImage: "arrow.clockwise")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.75))
            }
        }
        .padding(20)
        .background(
            LinearGradient(colors: [Color(hex: "CC0000"), Color(hex: "880000")],
                           startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 20)
        )
        .shadow(color: Color(hex: "CC0000").opacity(0.4), radius: 12, y: 6)
        .onTapGesture { selectedRace = race }
    }

    // MARK: - Upcoming Section

    private var upcomingSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionHeader("Upcoming", count: vm.upcomingRaces.count)
            ForEach(vm.upcomingRaces) { race in
                RaceRowView(race: race, dateComponents: vm.formattedDayMonth(race.date))
                    .onTapGesture { selectedRace = race }
                    .padding(.horizontal, 12)
            }
        }
    }

    // MARK: - Completed Section

    private var completedSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionHeader("Completed", count: vm.completedRaces.count)
            ForEach(vm.completedRaces) { race in
                RaceRowView(race: race, dateComponents: vm.formattedDayMonth(race.date))
                    .onTapGesture { selectedRace = race }
                    .padding(.horizontal, 12)
            }
        }
    }

    private func sectionHeader(_ title: String, count: Int) -> some View {
        HStack {
            Text(title)
                .font(.headline)
            Text("\(count)")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 8)
                .padding(.vertical, 2)
                .background(Color(.tertiarySystemGroupedBackground), in: Capsule())
        }
        .padding(.horizontal, 16)
    }
}

struct RaceRowView: View {
    let race: Race
    let dateComponents: (day: String, month: String)

    var body: some View {
        HStack(spacing: 14) {
            // Date badge
            VStack(spacing: 2) {
                Text(dateComponents.month.uppercased())
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.secondary)
                Text(dateComponents.day)
                    .font(.title2.weight(.black).monospacedDigit())
            }
            .frame(width: 44)

            Divider()
                .frame(height: 40)

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text("Round \(race.round)")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                    TrackTypeBadge(type: race.trackType)
                }
                Text(race.shortName)
                    .font(.subheadline.weight(.semibold))
                Text(race.trackName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            VStack(alignment: .trailing, spacing: 4) {
                StatusBadge(status: race.status)
                if race.status == .completed, let winner = race.results.first {
                    Text("#\(winner.driverNumber)")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color(hex: "CC0000"))
                }
            }

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(14)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 14))
        .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
    }
}

struct TrackTypeBadge: View {
    let type: TrackType
    var body: some View {
        Text(type.display)
            .font(.caption2.weight(.semibold))
            .foregroundStyle(type.color)
            .padding(.horizontal, 6)
            .padding(.vertical, 2)
            .background(type.color.opacity(0.15), in: Capsule())
    }
}

struct StatusBadge: View {
    let status: RaceStatus
    var body: some View {
        Text(status.label)
            .font(.caption2.weight(.bold))
            .foregroundStyle(status.color)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(status.color.opacity(0.15), in: Capsule())
    }
}
