import Foundation
import SwiftUI

class IndyCarDataService {
    static let shared = IndyCarDataService()
    private init() {}

    // MARK: - Drivers

    func fetchDrivers() -> [Driver] {
        return sampleDrivers().sorted { $0.stats.points > $1.stats.points }
    }

    // MARK: - Races

    func fetchRaces() -> [Race] {
        return sampleRaces().sorted { $0.round < $1.round }
    }

    // MARK: - Live Data Seed

    func initialCarPositions() -> [CarTrackPosition] {
        let drivers = sampleDrivers()
        return drivers.enumerated().map { index, driver in
            let spacing = 1.0 / Double(drivers.count)
            return CarTrackPosition(
                id: driver.number,
                driverNumber: driver.number,
                driverName: driver.fullName,
                teamColorHex: driver.teamColorHex,
                trackProgress: Double(index) * spacing,
                position: index + 1,
                lapNumber: 1,
                lastLapTime: "0:38.\(Int.random(in: 400...900))",
                gapToLeader: index == 0 ? "Leader" : "+\(String(format: "%.3f", Double(index) * 0.412))s",
                speed: Double.random(in: 215...230),
                isInPit: false,
                pitStopCount: 0,
                baseSpeed: Double.random(in: 0.0028...0.0033),
                pitCountdown: 0
            )
        }
    }

    // MARK: - Sample Data

    private func sampleDrivers() -> [Driver] {
        [
            Driver(id: 9, number: "9", firstName: "Scott", lastName: "Dixon",
                   team: "Chip Ganassi Racing", nationality: "New Zealand", flagEmoji: "🇳🇿",
                   teamColorHex: "E8272B",
                   stats: DriverStats(points: 412, wins: 4, podiums: 9, poles: 3, lapsLed: 412, starts: 18, bestFinish: 1, dnfs: 1, avgFinish: 4.2),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 1, points: 50, startingPosition: 2, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 3, points: 35, startingPosition: 1, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 2, points: 40, startingPosition: 3, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 1, points: 50, startingPosition: 2, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 4, points: 32, startingPosition: 5, status: "Running"),
                   ]),

            Driver(id: 2, number: "2", firstName: "Josef", lastName: "Newgarden",
                   team: "Team Penske", nationality: "USA", flagEmoji: "🇺🇸",
                   teamColorHex: "FFD700",
                   stats: DriverStats(points: 387, wins: 3, podiums: 8, poles: 4, lapsLed: 289, starts: 18, bestFinish: 1, dnfs: 2, avgFinish: 5.1),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 2, points: 40, startingPosition: 1, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 1, points: 50, startingPosition: 4, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 4, points: 32, startingPosition: 2, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 3, points: 35, startingPosition: 1, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 1, points: 50, startingPosition: 3, status: "Running"),
                   ]),

            Driver(id: 12, number: "12", firstName: "Will", lastName: "Power",
                   team: "Team Penske", nationality: "Australia", flagEmoji: "🇦🇺",
                   teamColorHex: "FFD700",
                   stats: DriverStats(points: 356, wins: 2, podiums: 7, poles: 5, lapsLed: 198, starts: 18, bestFinish: 1, dnfs: 1, avgFinish: 5.8),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 5, points: 30, startingPosition: 3, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 2, points: 40, startingPosition: 2, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 1, points: 50, startingPosition: 5, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 6, points: 28, startingPosition: 4, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 2, points: 40, startingPosition: 1, status: "Running"),
                   ]),

            Driver(id: 26, number: "26", firstName: "Colton", lastName: "Herta",
                   team: "Andretti Global", nationality: "USA", flagEmoji: "🇺🇸",
                   teamColorHex: "000000",
                   stats: DriverStats(points: 334, wins: 2, podiums: 6, poles: 2, lapsLed: 156, starts: 18, bestFinish: 1, dnfs: 2, avgFinish: 6.4),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 3, points: 35, startingPosition: 6, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 5, points: 30, startingPosition: 3, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 6, points: 28, startingPosition: 4, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 2, points: 40, startingPosition: 5, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 3, points: 35, startingPosition: 2, status: "Running"),
                   ]),

            Driver(id: 5, number: "5", firstName: "Pato", lastName: "O'Ward",
                   team: "Arrow McLaren", nationality: "Mexico", flagEmoji: "🇲🇽",
                   teamColorHex: "FF8000",
                   stats: DriverStats(points: 312, wins: 1, podiums: 5, poles: 3, lapsLed: 134, starts: 18, bestFinish: 1, dnfs: 3, avgFinish: 7.2),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 7, points: 26, startingPosition: 8, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 4, points: 32, startingPosition: 7, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 3, points: 35, startingPosition: 6, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 5, points: 30, startingPosition: 8, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 1, points: 50, startingPosition: 4, status: "Running"),
                   ]),

            Driver(id: 7, number: "7", firstName: "Alexander", lastName: "Rossi",
                   team: "Arrow McLaren", nationality: "USA", flagEmoji: "🇺🇸",
                   teamColorHex: "FF8000",
                   stats: DriverStats(points: 289, wins: 1, podiums: 4, poles: 1, lapsLed: 87, starts: 18, bestFinish: 1, dnfs: 2, avgFinish: 8.1),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 4, points: 32, startingPosition: 5, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 6, points: 28, startingPosition: 9, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 8, points: 24, startingPosition: 7, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 7, points: 26, startingPosition: 6, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 5, points: 30, startingPosition: 7, status: "Running"),
                   ]),

            Driver(id: 27, number: "27", firstName: "Kyle", lastName: "Kirkwood",
                   team: "Andretti Global", nationality: "USA", flagEmoji: "🇺🇸",
                   teamColorHex: "1E3A8A",
                   stats: DriverStats(points: 267, wins: 1, podiums: 3, poles: 1, lapsLed: 64, starts: 18, bestFinish: 1, dnfs: 3, avgFinish: 9.0),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 6, points: 28, startingPosition: 10, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 8, points: 24, startingPosition: 6, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 5, points: 30, startingPosition: 9, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 9, points: 22, startingPosition: 10, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 7, points: 26, startingPosition: 8, status: "Running"),
                   ]),

            Driver(id: 6, number: "6", firstName: "Felix", lastName: "Rosenqvist",
                   team: "Meyer Shank Racing", nationality: "Sweden", flagEmoji: "🇸🇪",
                   teamColorHex: "006400",
                   stats: DriverStats(points: 245, wins: 0, podiums: 3, poles: 2, lapsLed: 43, starts: 18, bestFinish: 2, dnfs: 2, avgFinish: 9.8),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 8, points: 24, startingPosition: 7, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 3, points: 35, startingPosition: 8, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 9, points: 22, startingPosition: 11, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 4, points: 32, startingPosition: 7, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 8, points: 24, startingPosition: 9, status: "Running"),
                   ]),

            Driver(id: 15, number: "15", firstName: "Graham", lastName: "Rahal",
                   team: "Rahal Letterman Lanigan", nationality: "USA", flagEmoji: "🇺🇸",
                   teamColorHex: "8B0000",
                   stats: DriverStats(points: 223, wins: 0, podiums: 2, poles: 0, lapsLed: 21, starts: 18, bestFinish: 2, dnfs: 3, avgFinish: 10.5),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 10, points: 21, startingPosition: 12, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 7, points: 26, startingPosition: 11, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 12, points: 18, startingPosition: 13, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 11, points: 20, startingPosition: 12, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 6, points: 28, startingPosition: 10, status: "Running"),
                   ]),

            Driver(id: 45, number: "45", firstName: "Christian", lastName: "Lundgaard",
                   team: "Rahal Letterman Lanigan", nationality: "Denmark", flagEmoji: "🇩🇰",
                   teamColorHex: "8B0000",
                   stats: DriverStats(points: 211, wins: 0, podiums: 2, poles: 1, lapsLed: 18, starts: 18, bestFinish: 2, dnfs: 4, avgFinish: 11.2),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 9, points: 22, startingPosition: 11, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 9, points: 22, startingPosition: 10, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 11, points: 20, startingPosition: 12, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 10, points: 21, startingPosition: 9, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 9, points: 22, startingPosition: 11, status: "Running"),
                   ]),

            Driver(id: 28, number: "28", firstName: "Marcus", lastName: "Ericsson",
                   team: "Andretti Global", nationality: "Sweden", flagEmoji: "🇸🇪",
                   teamColorHex: "1E3A8A",
                   stats: DriverStats(points: 198, wins: 0, podiums: 1, poles: 0, lapsLed: 12, starts: 18, bestFinish: 3, dnfs: 4, avgFinish: 12.1),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 11, points: 20, startingPosition: 14, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 10, points: 21, startingPosition: 13, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 7, points: 26, startingPosition: 10, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 12, points: 18, startingPosition: 14, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 10, points: 21, startingPosition: 12, status: "Running"),
                   ]),

            Driver(id: 21, number: "21", firstName: "Rinus", lastName: "VeeKay",
                   team: "Ed Carpenter Racing", nationality: "Netherlands", flagEmoji: "🇳🇱",
                   teamColorHex: "4169E1",
                   stats: DriverStats(points: 187, wins: 0, podiums: 1, poles: 1, lapsLed: 28, starts: 18, bestFinish: 2, dnfs: 4, avgFinish: 12.8),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 12, points: 18, startingPosition: 9, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 11, points: 20, startingPosition: 12, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 10, points: 21, startingPosition: 8, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 13, points: 17, startingPosition: 11, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 11, points: 20, startingPosition: 13, status: "Running"),
                   ]),

            Driver(id: 77, number: "77", firstName: "Romain", lastName: "Grosjean",
                   team: "Juncos Hollinger Racing", nationality: "France", flagEmoji: "🇫🇷",
                   teamColorHex: "800080",
                   stats: DriverStats(points: 156, wins: 0, podiums: 0, poles: 0, lapsLed: 4, starts: 18, bestFinish: 5, dnfs: 5, avgFinish: 14.3),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 14, points: 16, startingPosition: 15, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 13, points: 17, startingPosition: 16, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 15, points: 15, startingPosition: 14, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 14, points: 16, startingPosition: 15, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 12, points: 18, startingPosition: 14, status: "Running"),
                   ]),

            Driver(id: 60, number: "60", firstName: "Simon", lastName: "Pagenaud",
                   team: "Meyer Shank Racing", nationality: "France", flagEmoji: "🇫🇷",
                   teamColorHex: "006400",
                   stats: DriverStats(points: 143, wins: 0, podiums: 0, poles: 0, lapsLed: 8, starts: 18, bestFinish: 6, dnfs: 5, avgFinish: 14.9),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 13, points: 17, startingPosition: 13, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 14, points: 16, startingPosition: 15, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 13, points: 17, startingPosition: 16, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 16, points: 14, startingPosition: 17, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 14, points: 16, startingPosition: 15, status: "Running"),
                   ]),

            Driver(id: 18, number: "18", firstName: "David", lastName: "Malukas",
                   team: "Dale Coyne Racing", nationality: "USA", flagEmoji: "🇺🇸",
                   teamColorHex: "2F4F4F",
                   stats: DriverStats(points: 134, wins: 0, podiums: 0, poles: 0, lapsLed: 2, starts: 18, bestFinish: 7, dnfs: 5, avgFinish: 15.6),
                   recentResults: [
                       RecentResult(id: 1, raceName: "Detroit", position: 15, points: 15, startingPosition: 16, status: "Running"),
                       RecentResult(id: 2, raceName: "Road America", position: 15, points: 15, startingPosition: 17, status: "Running"),
                       RecentResult(id: 3, raceName: "Iowa Race 1", position: 14, points: 16, startingPosition: 15, status: "Running"),
                       RecentResult(id: 4, raceName: "Iowa Race 2", position: 15, points: 15, startingPosition: 16, status: "Running"),
                       RecentResult(id: 5, raceName: "Toronto", position: 13, points: 17, startingPosition: 16, status: "Running"),
                   ]),
        ]
    }

    private func sampleRaces() -> [Race] {
        let cal = Calendar.current
        let now = Date()
        func date(_ month: Int, _ day: Int) -> Date {
            cal.date(from: DateComponents(year: 2025, month: month, day: day)) ?? now
        }

        return [
            Race(id: 1, round: 1, name: "Firestone Grand Prix of St. Petersburg",
                 shortName: "St. Pete", trackName: "Streets of St. Petersburg",
                 trackType: .streetCircuit, city: "St. Petersburg", country: "USA",
                 date: date(3, 2), laps: 100, distanceMiles: 170.0, status: .completed,
                 results: stPeteResults(), weather: "Sunny, 74°F", trackLength: 1.8),

            Race(id: 2, round: 2, name: "Acura Grand Prix of Long Beach",
                 shortName: "Long Beach", trackName: "Streets of Long Beach",
                 trackType: .streetCircuit, city: "Long Beach", country: "USA",
                 date: date(4, 13), laps: 85, distanceMiles: 166.5, status: .completed,
                 results: longBeachResults(), weather: "Partly Cloudy, 68°F", trackLength: 1.968),

            Race(id: 3, round: 3, name: "Children's of Alabama Indy Grand Prix",
                 shortName: "Barber", trackName: "Barber Motorsports Park",
                 trackType: .roadCourse, city: "Birmingham", country: "USA",
                 date: date(5, 4), laps: 90, distanceMiles: 166.5, status: .completed,
                 results: barberResults(), weather: "Cloudy, 71°F", trackLength: 2.38),

            Race(id: 4, round: 4, name: "Indianapolis 500",
                 shortName: "Indy 500", trackName: "Indianapolis Motor Speedway",
                 trackType: .oval, city: "Indianapolis", country: "USA",
                 date: date(5, 25), laps: 200, distanceMiles: 500.0, status: .completed,
                 results: indy500Results(), weather: "Sunny, 82°F", trackLength: 2.5),

            Race(id: 5, round: 5, name: "Chevrolet Detroit Grand Prix",
                 shortName: "Detroit", trackName: "Detroit Grand Prix Circuit",
                 trackType: .streetCircuit, city: "Detroit", country: "USA",
                 date: date(6, 1), laps: 70, distanceMiles: 154.0, status: .completed,
                 results: detroitResults(), weather: "Overcast, 65°F", trackLength: 2.2),

            Race(id: 6, round: 6, name: "Sonsio Grand Prix at Road America",
                 shortName: "Road America", trackName: "Road America",
                 trackType: .roadCourse, city: "Elkhart Lake", country: "USA",
                 date: date(6, 22), laps: 55, distanceMiles: 220.0, status: .completed,
                 results: roadAmericaResults(), weather: "Sunny, 78°F", trackLength: 4.048),

            Race(id: 7, round: 7, name: "Hy-Vee INDYCAR Race Weekend – Race 1",
                 shortName: "Iowa R1", trackName: "Iowa Speedway",
                 trackType: .oval, city: "Newton", country: "USA",
                 date: date(7, 13), laps: 250, distanceMiles: 187.5, status: .completed,
                 results: iowaR1Results(), weather: "Hot, 91°F", trackLength: 0.875),

            Race(id: 8, round: 8, name: "Hy-Vee INDYCAR Race Weekend – Race 2",
                 shortName: "Iowa R2", trackName: "Iowa Speedway",
                 trackType: .oval, city: "Newton", country: "USA",
                 date: date(7, 14), laps: 250, distanceMiles: 187.5, status: .completed,
                 results: iowaR2Results(), weather: "Sunny, 88°F", trackLength: 0.875),

            Race(id: 9, round: 9, name: "Honda Indy Toronto",
                 shortName: "Toronto", trackName: "Streets of Toronto",
                 trackType: .streetCircuit, city: "Toronto", country: "Canada",
                 date: date(7, 20), laps: 85, distanceMiles: 150.7, status: .completed,
                 results: torontoResults(), weather: "Sunny, 82°F", trackLength: 1.755),

            Race(id: 10, round: 10, name: "Gallagher Grand Prix",
                 shortName: "IMS Road", trackName: "Indianapolis Motor Speedway Road Course",
                 trackType: .roadCourse, city: "Indianapolis", country: "USA",
                 date: date(7, 27), laps: 85, distanceMiles: 209.1, status: .upcoming,
                 results: [], weather: "TBD", trackLength: 2.439),

            Race(id: 11, round: 11, name: "Big Machine Music City Grand Prix",
                 shortName: "Nashville", trackName: "Nashville Street Circuit",
                 trackType: .streetCircuit, city: "Nashville", country: "USA",
                 date: date(8, 10), laps: 80, distanceMiles: 159.2, status: .upcoming,
                 results: [], weather: "TBD", trackLength: 1.99),

            Race(id: 12, round: 12, name: "BITNILE.com Grand Prix of Portland",
                 shortName: "Portland", trackName: "Portland International Raceway",
                 trackType: .roadCourse, city: "Portland", country: "USA",
                 date: date(8, 24), laps: 105, distanceMiles: 209.0, status: .upcoming,
                 results: [], weather: "TBD", trackLength: 1.967),

            Race(id: 13, round: 13, name: "Bommarito Automotive Group 500",
                 shortName: "Gateway", trackName: "World Wide Technology Raceway",
                 trackType: .oval, city: "Madison", country: "USA",
                 date: date(8, 31), laps: 260, distanceMiles: 494.4, status: .upcoming,
                 results: [], weather: "TBD", trackLength: 1.25),

            Race(id: 14, round: 14, name: "Grand Prix of Monterey",
                 shortName: "Laguna Seca", trackName: "WeatherTech Raceway Laguna Seca",
                 trackType: .roadCourse, city: "Monterey", country: "USA",
                 date: date(9, 21), laps: 95, distanceMiles: 210.8, status: .upcoming,
                 results: [], weather: "TBD", trackLength: 2.238),
        ]
    }

    // MARK: - Race Results

    private func stPeteResults() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "2", driverName: "Josef Newgarden", teamName: "Team Penske", lapsCompleted: 100, timeOrGap: "1:42:18.347", status: "Running", points: 50, fastestLap: true, startingPosition: 3),
            RaceResult(id: 2, position: 2, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 100, timeOrGap: "+1.823s", status: "Running", points: 40, fastestLap: false, startingPosition: 1),
            RaceResult(id: 3, position: 3, driverNumber: "26", driverName: "Colton Herta", teamName: "Andretti Global", lapsCompleted: 100, timeOrGap: "+4.211s", status: "Running", points: 35, fastestLap: false, startingPosition: 5),
            RaceResult(id: 4, position: 4, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 100, timeOrGap: "+7.892s", status: "Running", points: 32, fastestLap: false, startingPosition: 2),
            RaceResult(id: 5, position: 5, driverNumber: "5", driverName: "Pato O'Ward", teamName: "Arrow McLaren", lapsCompleted: 100, timeOrGap: "+12.456s", status: "Running", points: 30, fastestLap: false, startingPosition: 8),
        ]
    }

    private func longBeachResults() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 85, timeOrGap: "1:44:21.112", status: "Running", points: 50, fastestLap: false, startingPosition: 1),
            RaceResult(id: 2, position: 2, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 85, timeOrGap: "+2.341s", status: "Running", points: 40, fastestLap: true, startingPosition: 4),
            RaceResult(id: 3, position: 3, driverNumber: "5", driverName: "Pato O'Ward", teamName: "Arrow McLaren", lapsCompleted: 85, timeOrGap: "+5.678s", status: "Running", points: 35, fastestLap: false, startingPosition: 6),
            RaceResult(id: 4, position: 4, driverNumber: "7", driverName: "Alexander Rossi", teamName: "Arrow McLaren", lapsCompleted: 85, timeOrGap: "+8.901s", status: "Running", points: 32, fastestLap: false, startingPosition: 3),
            RaceResult(id: 5, position: 5, driverNumber: "2", driverName: "Josef Newgarden", teamName: "Team Penske", lapsCompleted: 85, timeOrGap: "+11.234s", status: "Running", points: 30, fastestLap: false, startingPosition: 2),
        ]
    }

    private func barberResults() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 90, timeOrGap: "1:52:34.891", status: "Running", points: 50, fastestLap: true, startingPosition: 2),
            RaceResult(id: 2, position: 2, driverNumber: "2", driverName: "Josef Newgarden", teamName: "Team Penske", lapsCompleted: 90, timeOrGap: "+0.987s", status: "Running", points: 40, fastestLap: false, startingPosition: 1),
            RaceResult(id: 3, position: 3, driverNumber: "6", driverName: "Felix Rosenqvist", teamName: "Meyer Shank Racing", lapsCompleted: 90, timeOrGap: "+3.456s", status: "Running", points: 35, fastestLap: false, startingPosition: 7),
            RaceResult(id: 4, position: 4, driverNumber: "26", driverName: "Colton Herta", teamName: "Andretti Global", lapsCompleted: 90, timeOrGap: "+6.123s", status: "Running", points: 32, fastestLap: false, startingPosition: 5),
            RaceResult(id: 5, position: 5, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 90, timeOrGap: "+9.456s", status: "Running", points: 30, fastestLap: false, startingPosition: 3),
        ]
    }

    private func indy500Results() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "2", driverName: "Josef Newgarden", teamName: "Team Penske", lapsCompleted: 200, timeOrGap: "2:48:31.456", status: "Running", points: 100, fastestLap: false, startingPosition: 5),
            RaceResult(id: 2, position: 2, driverNumber: "26", driverName: "Colton Herta", teamName: "Andretti Global", lapsCompleted: 200, timeOrGap: "+0.432s", status: "Running", points: 80, fastestLap: false, startingPosition: 2),
            RaceResult(id: 3, position: 3, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 200, timeOrGap: "+1.234s", status: "Running", points: 65, fastestLap: true, startingPosition: 8),
            RaceResult(id: 4, position: 4, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 200, timeOrGap: "+3.456s", status: "Running", points: 55, fastestLap: false, startingPosition: 1),
            RaceResult(id: 5, position: 5, driverNumber: "5", driverName: "Pato O'Ward", teamName: "Arrow McLaren", lapsCompleted: 200, timeOrGap: "+5.678s", status: "Running", points: 50, fastestLap: false, startingPosition: 10),
            RaceResult(id: 6, position: 6, driverNumber: "7", driverName: "Alexander Rossi", teamName: "Arrow McLaren", lapsCompleted: 200, timeOrGap: "+8.901s", status: "Running", points: 45, fastestLap: false, startingPosition: 7),
            RaceResult(id: 7, position: 7, driverNumber: "27", driverName: "Kyle Kirkwood", teamName: "Andretti Global", lapsCompleted: 200, timeOrGap: "+12.234s", status: "Running", points: 40, fastestLap: false, startingPosition: 12),
        ]
    }

    private func detroitResults() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 70, timeOrGap: "1:38:12.334", status: "Running", points: 50, fastestLap: false, startingPosition: 2),
            RaceResult(id: 2, position: 2, driverNumber: "2", driverName: "Josef Newgarden", teamName: "Team Penske", lapsCompleted: 70, timeOrGap: "+2.567s", status: "Running", points: 40, fastestLap: true, startingPosition: 1),
            RaceResult(id: 3, position: 3, driverNumber: "26", driverName: "Colton Herta", teamName: "Andretti Global", lapsCompleted: 70, timeOrGap: "+4.891s", status: "Running", points: 35, fastestLap: false, startingPosition: 6),
            RaceResult(id: 4, position: 4, driverNumber: "7", driverName: "Alexander Rossi", teamName: "Arrow McLaren", lapsCompleted: 70, timeOrGap: "+7.123s", status: "Running", points: 32, fastestLap: false, startingPosition: 5),
            RaceResult(id: 5, position: 5, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 70, timeOrGap: "+10.456s", status: "Running", points: 30, fastestLap: false, startingPosition: 3),
        ]
    }

    private func roadAmericaResults() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "2", driverName: "Josef Newgarden", teamName: "Team Penske", lapsCompleted: 55, timeOrGap: "1:54:23.678", status: "Running", points: 50, fastestLap: false, startingPosition: 4),
            RaceResult(id: 2, position: 2, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 55, timeOrGap: "+1.234s", status: "Running", points: 40, fastestLap: true, startingPosition: 2),
            RaceResult(id: 3, position: 3, driverNumber: "6", driverName: "Felix Rosenqvist", teamName: "Meyer Shank Racing", lapsCompleted: 55, timeOrGap: "+3.456s", status: "Running", points: 35, fastestLap: false, startingPosition: 8),
            RaceResult(id: 4, position: 4, driverNumber: "5", driverName: "Pato O'Ward", teamName: "Arrow McLaren", lapsCompleted: 55, timeOrGap: "+6.789s", status: "Running", points: 32, fastestLap: false, startingPosition: 7),
            RaceResult(id: 5, position: 5, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 55, timeOrGap: "+9.012s", status: "Running", points: 30, fastestLap: false, startingPosition: 1),
        ]
    }

    private func iowaR1Results() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 250, timeOrGap: "1:51:44.123", status: "Running", points: 50, fastestLap: false, startingPosition: 5),
            RaceResult(id: 2, position: 2, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 250, timeOrGap: "+0.678s", status: "Running", points: 40, fastestLap: true, startingPosition: 3),
            RaceResult(id: 3, position: 3, driverNumber: "5", driverName: "Pato O'Ward", teamName: "Arrow McLaren", lapsCompleted: 250, timeOrGap: "+2.345s", status: "Running", points: 35, fastestLap: false, startingPosition: 6),
            RaceResult(id: 4, position: 4, driverNumber: "2", driverName: "Josef Newgarden", teamName: "Team Penske", lapsCompleted: 250, timeOrGap: "+4.567s", status: "Running", points: 32, fastestLap: false, startingPosition: 2),
            RaceResult(id: 5, position: 5, driverNumber: "27", driverName: "Kyle Kirkwood", teamName: "Andretti Global", lapsCompleted: 250, timeOrGap: "+6.789s", status: "Running", points: 30, fastestLap: false, startingPosition: 9),
        ]
    }

    private func iowaR2Results() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 250, timeOrGap: "1:49:56.789", status: "Running", points: 50, fastestLap: true, startingPosition: 2),
            RaceResult(id: 2, position: 2, driverNumber: "26", driverName: "Colton Herta", teamName: "Andretti Global", lapsCompleted: 250, timeOrGap: "+1.234s", status: "Running", points: 40, fastestLap: false, startingPosition: 5),
            RaceResult(id: 3, position: 3, driverNumber: "2", driverName: "Josef Newgarden", teamName: "Team Penske", lapsCompleted: 250, timeOrGap: "+2.567s", status: "Running", points: 35, fastestLap: false, startingPosition: 1),
            RaceResult(id: 4, position: 4, driverNumber: "6", driverName: "Felix Rosenqvist", teamName: "Meyer Shank Racing", lapsCompleted: 250, timeOrGap: "+4.890s", status: "Running", points: 32, fastestLap: false, startingPosition: 7),
            RaceResult(id: 5, position: 5, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 250, timeOrGap: "+7.123s", status: "Running", points: 30, fastestLap: false, startingPosition: 4),
        ]
    }

    private func torontoResults() -> [RaceResult] {
        [
            RaceResult(id: 1, position: 1, driverNumber: "5", driverName: "Pato O'Ward", teamName: "Arrow McLaren", lapsCompleted: 85, timeOrGap: "1:46:33.456", status: "Running", points: 50, fastestLap: false, startingPosition: 4),
            RaceResult(id: 2, position: 2, driverNumber: "12", driverName: "Will Power", teamName: "Team Penske", lapsCompleted: 85, timeOrGap: "+1.789s", status: "Running", points: 40, fastestLap: true, startingPosition: 1),
            RaceResult(id: 3, position: 3, driverNumber: "26", driverName: "Colton Herta", teamName: "Andretti Global", lapsCompleted: 85, timeOrGap: "+4.012s", status: "Running", points: 35, fastestLap: false, startingPosition: 2),
            RaceResult(id: 4, position: 4, driverNumber: "9", driverName: "Scott Dixon", teamName: "Chip Ganassi Racing", lapsCompleted: 85, timeOrGap: "+7.345s", status: "Running", points: 32, fastestLap: false, startingPosition: 5),
            RaceResult(id: 5, position: 5, driverNumber: "7", driverName: "Alexander Rossi", teamName: "Arrow McLaren", lapsCompleted: 85, timeOrGap: "+10.678s", status: "Running", points: 30, fastestLap: false, startingPosition: 7),
        ]
    }
}
