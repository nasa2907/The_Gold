//
//  DailyOverviewView.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import SwiftUI

// DailyOverviewView zeigt die Tagesuebersicht.
// Der Benutzer sieht Wasserfortschritt und kann Gewohnheiten für heute abhaken.
struct DailyOverviewView: View {
    @EnvironmentObject private var appData: AppData
    @State private var isShowingGoalSettings = false

    private var todayWater: Int {
        appData.totalWater(on: Date())
    }

// Berechnet den Fortschreitt zum taeglichen Wasserziel als Wert zw 0 und 1
    private var waterProgress: Double {
        guard appData.profile.dailyWaterGoalMl > 0 else { return 0 }
        return min(Double(todayWater) / Double(appData.profile.dailyWaterGoalMl), 1.0)
    }

    var body: some View {
        NavigationStack {
            List {
                Section("Wasser heute") {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Button {
                                appData.removeWater(amountMl: 10)
                            } label: {
                                Image(systemName: "minus.circle.fill")
                                    .font(.title2)
                            }
                            .buttonStyle(.borderless)

                            Spacer()

                            Text("\(todayWater) ml / \(appData.profile.dailyWaterGoalMl) ml")
                                .font(.headline)

                            Spacer()

                            Button {
                                appData.addWater(amountMl: 10)
                            } label: {
                                Image(systemName: "plus.circle.fill")
                                    .font(.title2)
                            }
                            .buttonStyle(.borderless)
                        }

                        ProgressView(value: waterProgress)
                    }
                    .padding(.vertical, 4)

                    HStack {
                        WaterButton(amount: 150, appData: appData)
                        WaterButton(amount: 250, appData: appData)
                        WaterButton(amount: 500, appData: appData)
                    }

                    Button {
                        appData.clearWater()
                    } label: {
                        Label("Clear", systemImage: "trash")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                }

                Section("Gewohnheiten") {
                    if appData.habits.isEmpty {
                        Text("Noch keine Gewohnheiten angelegt.")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(appData.habits) { habit in
                            Button {
                                appData.toggleHabit(habit)
                            } label: {
                                HStack {
                                    Image(systemName: habit.isCompleted(on: Date()) ? "checkmark.circle.fill" : "circle")
                                        .foregroundStyle(habit.isCompleted(on: Date()) ? .green : .secondary)
                                    Text(habit.name)
                                        .foregroundStyle(.primary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Tagesübersicht")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingGoalSettings = true
                    } label: {
                        Image(systemName: "target")
                    }
                }
            }
            .sheet(isPresented: $isShowingGoalSettings) {
                GoalSettingsView()
            }
        }
    }
}

// Button zum schnellen Eintragen einer festen Wassermenge.
private struct WaterButton: View {
    let amount: Int
    let appData: AppData

    var body: some View {
        Button {
            appData.addWater(amountMl: amount)
        } label: {
            Text("+\(amount) ml")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.bordered)
    }
}

#Preview {
    DailyOverviewView()
        .environmentObject(AppData())
}
