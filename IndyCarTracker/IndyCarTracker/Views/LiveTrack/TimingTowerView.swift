import SwiftUI

struct TimingTowerView: View {
    let carPositions: [CarTrackPosition]
    let sessionState: RaceSessionState
    @State private var highlightedId: String?

    var sortedCars: [CarTrackPosition] {
        carPositions.sorted { $0.position < $1.position }
    }

    var body: some View {
        VStack(spacing: 0) {
            timingHeader
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(sortedCars) { car in
                        TimingRow(
                            car: car,
                            isHighlighted: highlightedId == car.id
                        )
                        .onTapGesture {
                            withAnimation(.spring(response: 0.2)) {
                                highlightedId = highlightedId == car.id ? nil : car.id
                            }
                        }
                        Divider()
                            .padding(.leading, 50)
                    }
                }
            }
        }
        .background(Color(.systemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var timingHeader: some View {
        HStack {
            Text("POS").frame(width: 32, alignment: .center)
            Text("NO").frame(width: 28, alignment: .center)
            Text("Driver").frame(maxWidth: .infinity, alignment: .leading)
            Text("GAP").frame(width: 80, alignment: .trailing)
            Text("LAP").frame(width: 52, alignment: .trailing)
        }
        .font(.caption2.weight(.bold))
        .foregroundStyle(.secondary)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(.secondarySystemGroupedBackground))
    }
}

struct TimingRow: View {
    let car: CarTrackPosition
    let isHighlighted: Bool

    var body: some View {
        HStack(spacing: 0) {
            // Position
            positionIndicator
                .frame(width: 32, alignment: .center)

            // Car number
            Text(car.driverNumber)
                .font(.system(size: 10, weight: .black))
                .foregroundStyle(.white)
                .frame(width: 22, height: 16)
                .background(car.isInPit ? Color.gray : car.teamColor, in: RoundedRectangle(cornerRadius: 3))
                .frame(width: 28, alignment: .center)

            // Driver name
            VStack(alignment: .leading, spacing: 1) {
                Text(shortName(car.driverName))
                    .font(.subheadline.weight(.semibold))
                if car.isInPit {
                    Text("PIT STOP • \(car.pitStopCount + 1)")
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(.yellow)
                } else {
                    Text("Lap \(car.lapNumber) • \(String(format: "%.0f", car.speed)) mph")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.leading, 4)

            // Gap
            Text(car.gapToLeader)
                .font(.caption.monospacedDigit())
                .foregroundStyle(car.position == 1 ? .green : .secondary)
                .frame(width: 80, alignment: .trailing)

            // Last lap time
            Text(car.lastLapTime)
                .font(.caption2.monospacedDigit())
                .foregroundStyle(.secondary)
                .frame(width: 52, alignment: .trailing)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 9)
        .background(isHighlighted ? car.teamColor.opacity(0.1) : Color.clear)
        .animation(.easeInOut(duration: 0.15), value: car.position)
    }

    private var positionIndicator: some View {
        ZStack {
            if car.position <= 3 {
                Circle()
                    .fill(medalColor)
                    .frame(width: 22, height: 22)
                Text("\(car.position)")
                    .font(.system(size: 10, weight: .black))
                    .foregroundStyle(.white)
            } else {
                Text("\(car.position)")
                    .font(.subheadline.monospacedDigit().weight(.semibold))
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var medalColor: Color {
        switch car.position {
        case 1: return Color(hex: "FFD700")
        case 2: return Color(hex: "C0C0C0")
        case 3: return Color(hex: "CD7F32")
        default: return .clear
        }
    }

    private func shortName(_ full: String) -> String {
        let parts = full.components(separatedBy: " ")
        guard parts.count >= 2 else { return full }
        return (parts.first?.prefix(1) ?? "") + ". " + (parts.last ?? "")
    }
}
