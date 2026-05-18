import Foundation
import SwiftUI

enum TrackType {
    case oval, roadCourse, streetCircuit

    var icon: String {
        switch self {
        case .oval: return "oval"
        case .roadCourse: return "road.lanes"
        case .streetCircuit: return "building.2"
        }
    }
    var display: String {
        switch self {
        case .oval: return "Oval"
        case .roadCourse: return "Road Course"
        case .streetCircuit: return "Street Circuit"
        }
    }
    var color: Color {
        switch self {
        case .oval: return .orange
        case .roadCourse: return .green
        case .streetCircuit: return .blue
        }
    }
}

enum RaceStatus {
    case upcoming, inProgress, completed

    var label: String {
        switch self {
        case .upcoming: return "Upcoming"
        case .inProgress: return "LIVE"
        case .completed: return "Final"
        }
    }
    var color: Color {
        switch self {
        case .upcoming: return .blue
        case .inProgress: return .green
        case .completed: return .gray
        }
    }
}

struct Race: Identifiable {
    let id: Int
    let round: Int
    let name: String
    let shortName: String
    let trackName: String
    let trackType: TrackType
    let city: String
    let country: String
    let date: Date
    let laps: Int
    let distanceMiles: Double
    let status: RaceStatus
    var results: [RaceResult]
    var weather: String
    var trackLength: Double // miles per lap
}

struct RaceResult: Identifiable {
    let id: Int
    let position: Int
    let driverNumber: String
    let driverName: String
    let teamName: String
    let lapsCompleted: Int
    let timeOrGap: String
    let status: String
    let points: Double
    let fastestLap: Bool
    let startingPosition: Int

    var positionColor: Color {
        switch position {
        case 1: return Color(hex: "FFD700")
        case 2: return Color(hex: "C0C0C0")
        case 3: return Color(hex: "CD7F32")
        default: return .primary
        }
    }
}
