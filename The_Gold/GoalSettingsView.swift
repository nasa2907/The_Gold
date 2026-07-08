//
//  GoalSettingsView.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import SwiftUI

// GoalSettingsView setzt den Use Case Tagesziel festlegen um.
// Hier kann der Benutzer sein Wasserziel ändern und Gewohnheiten verwalten.
struct GoalSettingsView: View {
    @EnvironmentObject private var appData: AppData
    @Environment(\.dismiss) private var dismiss

    @State private var waterGoal: Int = 2000
    @State private var newHabitName: String = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Wasserziel") {
                    Stepper("Ziel: \(waterGoal) ml", value: $waterGoal, in: 500...5000, step: 250)
                }

                Section("Gewohnheiten") {
                    ForEach(appData.habits) { habit in
                        Text(habit.name)
                    }
                    .onDelete { offsets in
                        appData.deleteHabit(at: offsets)
                    }

                    HStack {
                        TextField("Neue Gewohnheit", text: $newHabitName)
                        Button("Hinzufügen") {
                            appData.addHabit(name: newHabitName)
                            newHabitName = ""
                        }
                        .disabled(newHabitName.trimmingCharacters(in: .whitespaces).isEmpty)
                    }
                }
            }
            .navigationTitle("Tagesziel festlegen")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fertig") {
                        appData.profile.dailyWaterGoalMl = waterGoal
                        dismiss()
                    }
                }
            }
            .onAppear {
                waterGoal = appData.profile.dailyWaterGoalMl
            }
        }
    }
}

#Preview {
    GoalSettingsView()
        .environmentObject(AppData())
}
