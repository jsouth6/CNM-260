import SwiftUI

struct Driver: Identifiable, Hashable {
    let id: Int
    let number: String
    let firstName: String
    let lastName: String
    let team: String
    let nationality: String
    let flagEmoji: String
    let teamColorHex: String
    var stats: DriverStats
    var recentResults: [RecentResult]

    var fullName: String { "\(firstName) \(lastName)" }
    var teamColor: Color { Color(hex: teamColorHex) }
}

struct DriverStats: Hashable {
    var points: Double
    var wins: Int
    var podiums: Int
    var poles: Int
    var lapsLed: Int
    var starts: Int
    var bestFinish: Int
    var dnfs: Int
    var avgFinish: Double
}

struct RecentResult: Identifiable, Hashable {
    let id: Int
    let raceName: String
    let position: Int
    let points: Double
    let startingPosition: Int
    let status: String

    var positionDisplay: String {
        guard status == "Running" else { return "DNF" }
        switch position {
        case 1: return "1st"
        case 2: return "2nd"
        case 3: return "3rd"
        default: return "\(position)th"
        }
    }

    var positionColor: Color {
        switch position {
        case 1: return Color(hex: "FFD700")
        case 2: return Color(hex: "C0C0C0")
        case 3: return Color(hex: "CD7F32")
        default: return .primary
        }
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
