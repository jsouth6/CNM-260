import Foundation
import Combine
import SwiftUI

class LiveTrackViewModel: ObservableObject {
    @Published var carPositions: [CarTrackPosition] = []
    @Published var sessionState = RaceSessionState()
    @Published var showTimingTower = false

    private var timer: AnyCancellable?
    private let service = IndyCarDataService.shared
    private var tickCount = 0
    private var cautionCountdown = 0

    func startSimulation() {
        carPositions = service.initialCarPositions()
        sessionState.isActive = true
        sessionState.lapNumber = 47
        sessionState.totalLaps = 200
        sessionState.flagStatus = .green
        sessionState.raceName = "Indianapolis 500"
        sessionState.trackName = "Indianapolis Motor Speedway"

        timer = Timer.publish(every: 0.12, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }

    func stopSimulation() {
        timer?.cancel()
        timer = nil
        sessionState.isActive = false
    }

    private func tick() {
        tickCount += 1

        // Handle caution periods
        if cautionCountdown > 0 {
            cautionCountdown -= 1
            if cautionCountdown == 0 {
                sessionState.flagStatus = .green
            }
        } else if tickCount % 400 == 0 {
            // Random caution ~every 400 ticks
            let roll = Int.random(in: 0...100)
            if roll < 25 {
                sessionState.flagStatus = .yellow
                cautionCountdown = Int.random(in: 60...120)
                sessionState.cautionCount += 1
            }
        }

        let isCaution = sessionState.flagStatus == .yellow
        let cautionSpeed = 0.0006

        carPositions = carPositions.map { car in
            var updated = car

            if updated.isInPit {
                updated.pitCountdown -= 1
                if updated.pitCountdown <= 0 {
                    updated.isInPit = false
                    updated.pitStopCount += 1
                    updated.trackProgress = 0.02 // exit pit lane
                }
                return updated
            }

            // Random pit stop
            if !isCaution && updated.pitStopCount < 3 && Int.random(in: 0...800) == 0 {
                updated.isInPit = true
                updated.pitCountdown = Int.random(in: 50...80)
                return updated
            }

            let speedFactor = isCaution ? cautionSpeed : updated.baseSpeed
            let jitter = Double.random(in: -0.0001...0.0001)
            updated.trackProgress += speedFactor + jitter
            if updated.trackProgress >= 1.0 {
                updated.trackProgress -= 1.0
                updated.lapNumber += 1
                updated.lastLapTime = randomLapTime(isCaution: isCaution)
            }

            updated.speed = isCaution ? Double.random(in: 80...100) : Double.random(in: 215...232)
            return updated
        }

        // Recalculate positions based on total distance (laps * progress)
        let sorted = carPositions
            .filter { !$0.isInPit }
            .sorted { a, b in
                let distA = Double(a.lapNumber) + a.trackProgress
                let distB = Double(b.lapNumber) + b.trackProgress
                return distA > distB
            }

        let leaderDist = sorted.first.map { Double($0.lapNumber) + $0.trackProgress } ?? 0

        carPositions = carPositions.map { car in
            var updated = car
            if let idx = sorted.firstIndex(where: { $0.id == car.id }) {
                updated.position = idx + 1
                if idx == 0 {
                    updated.gapToLeader = "Leader"
                } else {
                    let myDist = Double(car.lapNumber) + car.trackProgress
                    let gap = leaderDist - myDist
                    if gap > 1.0 {
                        updated.gapToLeader = "+\(Int(gap)) L"
                    } else {
                        updated.gapToLeader = "+\(String(format: "%.3f", gap * 38.4))s"
                    }
                }
            } else {
                // In pit
                updated.position = sorted.count + (carPositions.filter { $0.isInPit }.firstIndex { $0.id == car.id } ?? 0) + 1
                updated.gapToLeader = "PIT"
            }
            return updated
        }

        if let leader = carPositions.min(by: { $0.position < $1.position }) {
            sessionState.lapNumber = leader.lapNumber
            if sessionState.lapNumber >= sessionState.totalLaps {
                sessionState.flagStatus = .checkered
                stopSimulation()
            }
        }

        if tickCount % 150 == 0 {
            sessionState.leadChanges += 1
        }
    }

    private func randomLapTime(isCaution: Bool) -> String {
        if isCaution {
            let secs = Int.random(in: 55...75)
            let ms = Int.random(in: 0...999)
            return "0:\(secs).\(String(format: "%03d", ms))"
        }
        let secs = Int.random(in: 38...40)
        let ms = Int.random(in: 0...999)
        return "0:\(secs).\(String(format: "%03d", ms))"
    }

    var sortedByPosition: [CarTrackPosition] {
        carPositions.sorted { $0.position < $1.position }
    }
}
