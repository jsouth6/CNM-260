import SwiftUI

enum FlagStatus: String {
    case green = "Green"
    case yellow = "Yellow"
    case red = "Red"
    case white = "White"
    case checkered = "Checkered"
    case caution = "Caution"

    var color: Color {
        switch self {
        case .green: return .green
        case .yellow: return .yellow
        case .red: return .red
        case .white: return .white
        case .checkered: return .primary
        case .caution: return .orange
        }
    }
    var emoji: String {
        switch self {
        case .green: return "🟢"
        case .yellow: return "🟡"
        case .red: return "🔴"
        case .white: return "⚪"
        case .checkered: return "🏁"
        case .caution: return "🟠"
        }
    }
    var backgroundColor: Color {
        switch self {
        case .green: return Color.green.opacity(0.2)
        case .yellow: return Color.yellow.opacity(0.2)
        case .red: return Color.red.opacity(0.2)
        case .white: return Color.white.opacity(0.2)
        case .checkered: return Color.gray.opacity(0.2)
        case .caution: return Color.orange.opacity(0.2)
        }
    }
}

enum SessionType: String {
    case practice = "Practice"
    case qualifying = "Qualifying"
    case race = "Race"
    case warmup = "Warm-Up"
}

struct CarTrackPosition: Identifiable {
    let id: String
    var driverNumber: String
    var driverName: String
    var teamColorHex: String
    var trackProgress: Double
    var position: Int
    var lapNumber: Int
    var lastLapTime: String
    var gapToLeader: String
    var speed: Double
    var isInPit: Bool
    var pitStopCount: Int
    var baseSpeed: Double
    var pitCountdown: Int

    var teamColor: Color { Color(hex: teamColorHex) }
}

struct RaceSessionState {
    var flagStatus: FlagStatus = .green
    var lapNumber: Int = 1
    var totalLaps: Int = 200
    var sessionType: SessionType = .race
    var raceName: String = "Indianapolis 500"
    var trackName: String = "Indianapolis Motor Speedway"
    var isActive: Bool = true
    var fastestLapTime: String = "0:38.421"
    var fastestLapDriver: String = "Scott Dixon"
    var cautionCount: Int = 0
    var leadChanges: Int = 0
}
