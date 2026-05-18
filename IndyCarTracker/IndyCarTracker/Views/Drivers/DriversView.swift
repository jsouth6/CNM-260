import SwiftUI

struct DriversView: View {
    @StateObject private var vm = DriversViewModel()
    @State private var selectedDriver: Driver?

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                VStack(spacing: 0) {
                    headerBanner
                    driverList
                }
            }
            .navigationTitle("Championship")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $vm.searchText, prompt: "Search drivers or teams")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    teamFilterMenu
                }
            }
            .navigationDestination(item: $selectedDriver) { driver in
                DriverDetailView(driver: driver, standing: vm.standing(for: driver))
            }
        }
        .onAppear { vm.load() }
    }

    private var headerBanner: some View {
        HStack(spacing: 0) {
            ForEach(["#", "Driver", "Team", "PTS"], id: \.self) { col in
                Text(col)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: col == "Driver" ? .infinity : nil, alignment: col == "#" ? .center : .leading)
                    .frame(width: col == "#" ? 36 : col == "PTS" ? 60 : nil)
                    .padding(.vertical, 8)
            }
        }
        .padding(.horizontal)
        .background(Color(.secondarySystemGroupedBackground))
    }

    private var driverList: some View {
        List {
            ForEach(Array(vm.filteredDrivers.enumerated()), id: \.element.id) { index, driver in
                DriverRowView(driver: driver, position: index + 1)
                    .contentShape(Rectangle())
                    .onTapGesture { selectedDriver = driver }
                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
    }

    private var teamFilterMenu: some View {
        Menu {
            ForEach(vm.allTeams, id: \.self) { team in
                Button(action: { vm.selectedTeamFilter = team }) {
                    if vm.selectedTeamFilter == team {
                        Label(team, systemImage: "checkmark")
                    } else {
                        Text(team)
                    }
                }
            }
        } label: {
            Image(systemName: "line.3.horizontal.decrease.circle")
                .symbolVariant(vm.selectedTeamFilter == "All Teams" ? .none : .fill)
                .tint(.red)
        }
    }
}

struct DriverRowView: View {
    let driver: Driver
    let position: Int

    var body: some View {
        HStack(spacing: 12) {
            // Position
            positionBadge

            // Car number
            Text(driver.number)
                .font(.headline.monospacedDigit())
                .foregroundStyle(.white)
                .frame(width: 38, height: 28)
                .background(driver.teamColor, in: RoundedRectangle(cornerRadius: 6))

            // Driver info
            VStack(alignment: .leading, spacing: 2) {
                Text(driver.fullName)
                    .font(.subheadline.weight(.semibold))
                Text(driver.team)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // Points
            VStack(alignment: .trailing, spacing: 2) {
                Text("\(Int(driver.stats.points))")
                    .font(.headline.monospacedDigit().weight(.bold))
                Text("pts")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            .frame(width: 52, alignment: .trailing)

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.secondarySystemGroupedBackground))
                .shadow(color: .black.opacity(0.04), radius: 2, y: 1)
        )
        .padding(.horizontal, 12)
        .padding(.vertical, 4)
    }

    private var positionBadge: some View {
        ZStack {
            if position <= 3 {
                Circle()
                    .fill(medalColor)
                    .frame(width: 28, height: 28)
                Text("\(position)")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white)
            } else {
                Text("\(position)")
                    .font(.subheadline.monospacedDigit().weight(.semibold))
                    .foregroundStyle(.secondary)
                    .frame(width: 28)
            }
        }
    }

    private var medalColor: Color {
        switch position {
        case 1: return Color(hex: "FFD700")
        case 2: return Color(hex: "C0C0C0")
        case 3: return Color(hex: "CD7F32")
        default: return .clear
        }
    }
}
