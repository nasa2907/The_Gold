//
//  ProfileView.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import SwiftUI

// ProfileView setzt den Use Case Profil/Einstellungen verwalten um.
// Der Benutzer kann Name und persoenliche Ziele bearbeiten.
struct ProfileView: View {
    @EnvironmentObject private var appData: AppData

    var body: some View {
        Form {
            Section("Profil") {
                TextField("Name", text: $appData.profile.name)
            }

            Section("Ziele") {
                Stepper(
                    "Workouts pro Woche: \(appData.profile.weeklyWorkoutGoal)",
                    value: $appData.profile.weeklyWorkoutGoal,
                    in: 1...14
                )
                Stepper(
                    "Wasserziel: \(appData.profile.dailyWaterGoalMl) ml",
                    value: $appData.profile.dailyWaterGoalMl,
                    in: 500...5000,
                    step: 250
                )
            }

            Section("App") {
                LabeledContent("Version", value: "1.0")
            }
        }
        .navigationTitle("Profil & Einstellungen")
    }
}

#Preview {
    NavigationStack {
        ProfileView()
            .environmentObject(AppData())
    }
}
