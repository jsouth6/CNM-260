import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            DriversView()
                .tabItem {
                    Label("Drivers", systemImage: "person.2.fill")
                }

            ScheduleView()
                .tabItem {
                    Label("Schedule", systemImage: "calendar")
                }

            LiveTrackView()
                .tabItem {
                    Label("Live", systemImage: "flag.checkered.2.crossed")
                }
        }
        .tint(Color(hex: "CC0000"))
    }
}
