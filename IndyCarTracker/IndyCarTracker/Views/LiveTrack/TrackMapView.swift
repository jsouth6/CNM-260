import SwiftUI

struct TrackMapView: View {
    let carPositions: [CarTrackPosition]
    let flagStatus: FlagStatus
    @State private var selectedCar: String?

    var body: some View {
        GeometryReader { geo in
            ZStack {
                trackBackground(geo.size)
                trackSurface(geo.size)
                pitLane(geo.size)
                trackMarkings(geo.size)
                ForEach(carPositions.filter { !$0.isInPit }.sorted(by: { $0.position > $1.position })) { car in
                    carDot(car: car, size: geo.size)
                }
                trackOverlay(geo.size)
            }
        }
    }

    // MARK: - Track Layers

    private func trackBackground(_ size: CGSize) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(hex: "1C2526"))
            // Infield grass
            Ellipse()
                .fill(Color(hex: "1A3A1A"))
                .frame(width: size.width * 0.68, height: size.height * 0.58)
                .offset(x: size.width * 0.01, y: 0)
        }
    }

    private func trackSurface(_ size: CGSize) -> some View {
        // Outer track (grey asphalt ring)
        ZStack {
            Ellipse()
                .fill(Color(hex: "3A3A3A"))
                .frame(width: size.width * 0.88, height: size.height * 0.82)

            Ellipse()
                .fill(Color(hex: "1A3A1A"))
                .frame(width: size.width * 0.68, height: size.height * 0.58)
        }
        .overlay(
            // White racing line
            Ellipse()
                .strokeBorder(Color.white.opacity(0.15), lineWidth: 1)
                .frame(width: size.width * 0.78, height: size.height * 0.70)
        )
    }

    private func pitLane(_ size: CGSize) -> some View {
        // Pit lane on the bottom straight
        Rectangle()
            .fill(Color(hex: "2E2E2E"))
            .frame(width: size.width * 0.44, height: 8)
            .offset(y: size.height * 0.46)
            .overlay(
                Rectangle()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: size.width * 0.44, height: 1)
                    .offset(y: size.height * 0.46)
            )
    }

    private func trackMarkings(_ size: CGSize) -> some View {
        ZStack {
            // Start/Finish line
            Rectangle()
                .fill(Color.white.opacity(0.8))
                .frame(width: 3, height: 24)
                .offset(x: size.width * 0.44, y: size.height * 0.41)

            // Checkered start/finish pattern
            HStack(spacing: 2) {
                ForEach(0..<4, id: \.self) { i in
                    Rectangle()
                        .fill(i % 2 == 0 ? Color.white : Color.black)
                        .frame(width: 4, height: 8)
                }
            }
            .offset(x: size.width * 0.44, y: size.height * 0.41)

            // Turn labels
            ForEach([(1, CGPoint(x: -size.width * 0.36, y: -size.height * 0.32)),
                     (2, CGPoint(x: size.width * 0.36, y: -size.height * 0.32)),
                     (3, CGPoint(x: size.width * 0.36, y: size.height * 0.32)),
                     (4, CGPoint(x: -size.width * 0.36, y: size.height * 0.32))],
                    id: \.0) { num, pos in
                Text("T\(num)")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundStyle(.white.opacity(0.4))
                    .offset(x: pos.x, y: pos.y)
            }

            // IMS label
            Text("IMS")
                .font(.system(size: 11, weight: .black))
                .foregroundStyle(.white.opacity(0.25))
                .offset(y: -4)
        }
    }

    private func trackOverlay(_ size: CGSize) -> some View {
        // Flag status strip at top of track
        EmptyView()
    }

    // MARK: - Car Dot

    private func carDot(car: CarTrackPosition, size: CGSize) -> some View {
        let pos = trackPoint(progress: car.trackProgress, size: size)
        let isSelected = selectedCar == car.id
        let isLeader = car.position == 1

        return ZStack {
            if isSelected || isLeader {
                Circle()
                    .fill(car.teamColor.opacity(0.3))
                    .frame(width: 22, height: 22)
            }
            Circle()
                .fill(car.teamColor)
                .frame(width: isLeader ? 14 : 10, height: isLeader ? 14 : 10)
                .overlay(
                    Circle().strokeBorder(.white.opacity(0.6), lineWidth: 1)
                )
            if isLeader {
                Text(car.driverNumber)
                    .font(.system(size: 6, weight: .black))
                    .foregroundStyle(.white)
            }

            if isSelected {
                VStack(spacing: 0) {
                    Text(car.driverNumber)
                        .font(.system(size: 9, weight: .bold))
                        .padding(.horizontal, 5)
                        .padding(.vertical, 2)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 4))
                }
                .offset(y: -20)
            }
        }
        .position(pos)
        .onTapGesture {
            withAnimation(.spring(response: 0.3)) {
                selectedCar = selectedCar == car.id ? nil : car.id
            }
        }
        .animation(.linear(duration: 0.12), value: car.trackProgress)
    }

    // MARK: - Track Geometry

    func trackPoint(progress: Double, size: CGSize) -> CGPoint {
        let cx = size.width / 2
        let cy = size.height / 2
        let rx = size.width * 0.42
        let ry = size.height * 0.38

        // Start at bottom of track (pit straight), go clockwise
        let angle = (progress * 2 * .pi) - .pi / 2
        return CGPoint(
            x: cx + rx * cos(angle),
            y: cy + ry * sin(angle)
        )
    }
}

// MARK: - Pit Cars Overlay

struct PitCarsView: View {
    let carPositions: [CarTrackPosition]

    var pitCars: [CarTrackPosition] {
        carPositions.filter { $0.isInPit }.sorted { $0.position < $1.position }
    }

    var body: some View {
        if !pitCars.isEmpty {
            HStack(spacing: 4) {
                Image(systemName: "wrench.fill")
                    .font(.caption2)
                    .foregroundStyle(.yellow)
                ForEach(pitCars.prefix(4)) { car in
                    Text(car.driverNumber)
                        .font(.system(size: 9, weight: .bold))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 2)
                        .background(car.teamColor, in: RoundedRectangle(cornerRadius: 3))
                }
                if pitCars.count > 4 {
                    Text("+\(pitCars.count - 4)")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
        }
    }
}
