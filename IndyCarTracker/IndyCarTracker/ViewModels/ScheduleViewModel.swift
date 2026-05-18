import Foundation
import Combine

class ScheduleViewModel: ObservableObject {
    @Published var races: [Race] = []

    private let service = IndyCarDataService.shared

    var upcomingRaces: [Race] {
        races.filter { $0.status == .upcoming || $0.status == .inProgress }
    }

    var completedRaces: [Race] {
        races.filter { $0.status == .completed }.reversed()
    }

    var nextRace: Race? {
        upcomingRaces.first
    }

    var daysUntilNextRace: Int? {
        guard let next = nextRace else { return nil }
        let days = Calendar.current.dateComponents([.day], from: Date(), to: next.date).day ?? 0
        return max(0, days)
    }

    func load() {
        races = service.fetchRaces()
    }

    func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy"
        return formatter.string(from: date)
    }

    func formattedDayMonth(_ date: Date) -> (day: String, month: String) {
        let day = DateFormatter()
        day.dateFormat = "d"
        let month = DateFormatter()
        month.dateFormat = "MMM"
        return (day.string(from: date), month.string(from: date))
    }
}
