//
//  StatisticsView.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import SwiftUI

// StatisticsView setzt den Use Case Statistik/Fortschritt anzeigen um.
// Die View zeigt Fortschritte zu Workouts, Wasser und Gewohnheiten.
struct StatisticsView: View {
    @EnvironmentObject private var appData: AppData

    var body: some View {
        List {
            Section("Workouts") {
                LabeledContent("Workouts insgesamt", value: "\(appData.workouts.count)")
                LabeledContent("Workouts diese Woche", value: "\(appData.workoutsThisWeek)")
                VStack(alignment: .leading, spacing: 4) {
                    Text("Wochenziel: \(appData.profile.weeklyWorkoutGoal) Workouts")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    ProgressView(value: appData.weeklyWorkoutProgress)
                }
                .padding(.vertical, 4)
            }

            Section("Wasser") {
                LabeledContent("Heute getrunken", value: "\(appData.totalWater(on: Date())) ml")
                LabeledContent("Tagesziel", value: "\(appData.profile.dailyWaterGoalMl) ml")
            }

            Section("Gewohnheiten") {
                LabeledContent("Anzahl Gewohnheiten", value: "\(appData.habits.count)")
                VStack(alignment: .leading, spacing: 4) {
                    Text("Heute erledigt")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    ProgressView(value: appData.todayHabitProgress)
                }
                .padding(.vertical, 4)
            }
        }
        .navigationTitle("Statistik")
    }
}

#Preview {
    NavigationStack {
        StatisticsView()
            .environmentObject(AppData())
    }
}
