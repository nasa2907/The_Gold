//
//  AppData.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import Foundation
import Combine
import SwiftUI


// AppData ist die zentrale Datenverwaltung der App.
// Alle Views greifen über EnvironmentObject auf diese gemeinsamen Daten zu.
final class AppData: ObservableObject {
    @Published var workouts: [Workout] = []
    @Published var waterEntries: [WaterEntry] = []
    @Published var habits: [Habit] = []
    @Published var profile = UserProfile(name: "Benutzer", dailyWaterGoalMl: 2000, weeklyWorkoutGoal: 3)

    init() {
        loadSampleData()
    }

// Fuegt ein neues Workout zur Trainingsliste hinzu
    func addWorkout(_ workout: Workout) {
        workouts.append(workout)
    }

// Aktualisiert ein bestehendes Workout, wenn es bearbeitet wurde
    func updateWorkout(_ workout: Workout) {
        guard let index = workouts.firstIndex(where: { $0.id == workout.id }) else { return }
        workouts[index] = workout
    }

// Loescht ein komplettes Workout inklusive aller enthaltenen Uebungen
    func deleteWorkout(_ workout: Workout) {
        workouts.removeAll { $0.id == workout.id }
    }

// Fuegt der heutigen Wassermenge einen neuen Eintrag hinzu
    func addWater(amountMl: Int) {
        waterEntries.append(WaterEntry(amountMl: amountMl, date: Date()))
    }

// Entfernt Wasser von der heutigen Gesamtmenge ohne unter 0 ml zu gehen
    func removeWater(amountMl: Int, on date: Date = Date()) {
        let calendar = Calendar.current
        var remainingAmount = amountMl

        for index in waterEntries.indices.reversed() {
            guard remainingAmount > 0 else { break }
            guard calendar.isDate(waterEntries[index].date, inSameDayAs: date) else { continue }

            if waterEntries[index].amountMl <= remainingAmount {
                remainingAmount -= waterEntries[index].amountMl
                waterEntries.remove(at: index)
            } else {
                waterEntries[index].amountMl -= remainingAmount
                remainingAmount = 0
            }
        }
    }

// Loescht alle Wassereintraege des ajtuellen Tages
    func clearWater(on date: Date = Date()) {
        let calendar = Calendar.current
        waterEntries.removeAll { calendar.isDate($0.date, inSameDayAs: date) }
    }

// Summe aller Wassereintraege eines bestimmten Tages.
    func totalWater(on date: Date) -> Int {
        let calendar = Calendar.current
        return waterEntries
            .filter { calendar.isDate($0.date, inSameDayAs: date) }
            .reduce(0) { $0 + $1.amountMl }
    }

    // MARK: Gewohnheiten (UGewohnheit abhacken, UC Tagesziel festlegen)

    func toggleHabit(_ habit: Habit, on date: Date = Date()) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        let dateString = Habit.dateString(for: date)
        if habits[index].completedDateStrings.contains(dateString) {
            habits[index].completedDateStrings.remove(dateString)
        } else {
            habits[index].completedDateStrings.insert(dateString)
        }
    }

    func addHabit(name: String) {
        let trimmed = name.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        habits.append(Habit(name: trimmed))
    }

    func deleteHabit(at offsets: IndexSet) {
        habits.remove(atOffsets: offsets)
    }


    var workoutsThisWeek: Int {
        let calendar = Calendar.current
        guard let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date()) else { return 0 }
        return workouts.filter { $0.date >= weekAgo }.count
    }

    var weeklyWorkoutProgress: Double {
        guard profile.weeklyWorkoutGoal > 0 else { return 0 }
        return min(Double(workoutsThisWeek) / Double(profile.weeklyWorkoutGoal), 1.0)
    }

    var todayHabitProgress: Double {
        guard !habits.isEmpty else { return 0 }
        let completed = habits.filter { $0.isCompleted(on: Date()) }.count
        return Double(completed) / Double(habits.count)
    }


    private func loadSampleData() {
        habits = [
            Habit(name: "10.000 Schritte"),
            Habit(name: "Vitamine nehmen"),
            Habit(name: "Dehnen")
        ]
    }
}
