import SwiftUI

struct LiveTrackView: View {
    @StateObject private var vm = LiveTrackViewModel()
    @State private var showTiming = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground).ignoresSafeArea()
                VStack(spacing: 0) {
                    flagStatusBar
                    raceInfoBar
                    if showTiming {
                        timingPanel
                    } else {
                        trackPanel
                    }
                    statsBar
                }
            }
            .navigationTitle("Live Track")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(showTiming ? "Track View" : "Timing") {
                        withAnimation(.spring(response: 0.4)) {
                            showTiming.toggle()
                        }
                    }
                    .tint(.red)
                }
            }
        }
        .onAppear { vm.startSimulation() }
        .onDisappear { vm.stopSimulation() }
    }

    // MARK: - Flag Status Bar

    private var flagStatusBar: some View {
        HStack(spacing: 10) {
            Circle()
                .fill(vm.sessionState.flagStatus.color)
                .frame(width: 12, height: 12)
                .shadow(color: vm.sessionState.flagStatus.color, radius: 4)
                .animation(.easeInOut(duration: 0.3), value: vm.sessionState.flagStatus)

            Text(vm.sessionState.flagStatus.rawValue.uppercased() + " FLAG")
                .font(.caption.weight(.bold))
                .foregroundStyle(vm.sessionState.flagStatus.color)

            Spacer()

            Text(vm.sessionState.sessionType.rawValue.uppercased())
                .font(.caption2.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(Color(.tertiarySystemGroupedBackground), in: Capsule())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(vm.sessionState.flagStatus.backgroundColor.animation(.easeInOut(duration: 0.5), value: vm.sessionState.flagStatus))
    }

    // MARK: - Race Info Bar

    private var raceInfoBar: some View {
        VStack(spacing: 6) {
            Text(vm.sessionState.raceName)
                .font(.headline.weight(.bold))
            HStack(spacing: 20) {
                VStack(spacing: 2) {
                    Text("LAP")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text("\(vm.sessionState.lapNumber) / \(vm.sessionState.totalLaps)")
                        .font(.title3.weight(.black).monospacedDigit())
                }
                Divider().frame(height: 30)
                VStack(spacing: 2) {
                    Text("LEADER")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text(leaderDisplay)
                        .font(.subheadline.weight(.bold))
                }
                Divider().frame(height: 30)
                VStack(spacing: 2) {
                    Text("FASTEST")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(.secondary)
                    Text(vm.sessionState.fastestLapTime)
                        .font(.subheadline.weight(.bold).monospacedDigit())
                        .foregroundStyle(.purple)
                }
            }
        }
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity)
        .background(Color(.secondarySystemGroupedBackground))
    }

    // MARK: - Track Panel

    private var trackPanel: some View {
        VStack(spacing: 8) {
            TrackMapView(
                carPositions: vm.carPositions,
                flagStatus: vm.sessionState.flagStatus
            )
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(12)
            .background(Color(hex: "111518"), in: RoundedRectangle(cornerRadius: 20))
            .shadow(color: .black.opacity(0.3), radius: 8, y: 4)
            .padding(.horizontal, 12)
            .padding(.top, 8)

            HStack {
                PitCarsView(carPositions: vm.carPositions)
                Spacer()
                HStack(spacing: 12) {
                    legendDot(color: Color(hex: "FFD700"), label: "Leader")
                    legendDot(color: .red, label: "Running")
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
        }
        .frame(maxHeight: .infinity)
    }

    // MARK: - Timing Panel

    private var timingPanel: some View {
        TimingTowerView(
            carPositions: vm.carPositions,
            sessionState: vm.sessionState
        )
        .padding(.horizontal, 12)
        .padding(.top, 8)
        .frame(maxHeight: .infinity)
    }

    // MARK: - Stats Bar

    private var statsBar: some View {
        HStack(spacing: 0) {
            statItem(label: "Cars", value: "\(vm.carPositions.count)")
            Divider().frame(height: 28)
            statItem(label: "In Pit", value: "\(vm.carPositions.filter { $0.isInPit }.count)")
            Divider().frame(height: 28)
            statItem(label: "Cautions", value: "\(vm.sessionState.cautionCount)")
            Divider().frame(height: 28)
            statItem(label: "Lead Changes", value: "\(vm.sessionState.leadChanges)")
        }
        .padding(.vertical, 10)
        .background(Color(.secondarySystemGroupedBackground))
    }

    private func statItem(label: String, value: String) -> some View {
        VStack(spacing: 2) {
            Text(value)
                .font(.subheadline.weight(.bold).monospacedDigit())
            Text(label)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
    }

    private func legendDot(color: Color, label: String) -> some View {
        HStack(spacing: 4) {
            Circle()
                .fill(color)
                .frame(width: 8, height: 8)
            Text(label)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
    }

    private var leaderDisplay: String {
        let leader = vm.carPositions.first { $0.position == 1 }
        let parts = (leader?.driverName ?? "---").components(separatedBy: " ")
        return parts.last ?? "---"
    }
}
