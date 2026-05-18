import Foundation
import Combine

class DriversViewModel: ObservableObject {
    @Published var drivers: [Driver] = []
    @Published var searchText: String = ""
    @Published var selectedTeamFilter: String = "All Teams"

    private let service = IndyCarDataService.shared

    var allTeams: [String] {
        let teams = Set(drivers.map { $0.team })
        return ["All Teams"] + teams.sorted()
    }

    var filteredDrivers: [Driver] {
        drivers.filter { driver in
            let matchesSearch = searchText.isEmpty ||
                driver.fullName.localizedCaseInsensitiveContains(searchText) ||
                driver.number.contains(searchText) ||
                driver.team.localizedCaseInsensitiveContains(searchText)
            let matchesTeam = selectedTeamFilter == "All Teams" || driver.team == selectedTeamFilter
            return matchesSearch && matchesTeam
        }
    }

    func load() {
        drivers = service.fetchDrivers()
    }

    func standing(for driver: Driver) -> Int {
        (drivers.firstIndex { $0.id == driver.id } ?? 0) + 1
    }
}
