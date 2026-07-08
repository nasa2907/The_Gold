// Navdeep Sandhu, Louis Susio, 2 Personen

// Workout erstellen - Navdeep Sandhu
// Workout protokollieren - Navdeep Sandhu
// Trainingsverlauf anzeigen - Navdeep Sandhu
// Workout bearbeiten/löschen - Navdeep Sandhu

// Wasser eintragen - Louis Susio
// Tagesübersicht anzeigen - Louis Susio
// Gewohnheit abhaken - Louis Susio
// Tagesziel festlegen - Louis Susio

// Statistik/Fortschritt anzeigen - Navdeep Sandhu
// Profil/Einstellungen verwalten - Louis Susio

import SwiftUI

struct ContentView: View {
    @StateObject private var appData = AppData()

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            WorkoutListView()
                .tabItem {
                    Label("Workout", systemImage: "figure.strengthtraining.traditional")
                }

            DailyOverviewView()
                .tabItem {
                    Label("Wasser", systemImage: "drop.fill")
                }

            NavigationStack {
                List {
                    NavigationLink {
                        StatisticsView()
                    } label: {
                        Label("Statistik/Fortschritt", systemImage: "chart.bar.fill")
                    }

                    NavigationLink {
                        ProfileView()
                    } label: {
                        Label("Profil/Einstellungen", systemImage: "person.crop.circle")
                    }
                }
                .navigationTitle("Gemeinsam")
            }
            .tabItem {
                Label("Gemeinsam", systemImage: "person.2.fill")
            }
        }
        .environmentObject(appData)
        .tint(.orange)
    }
}

#Preview {
    ContentView()
}
