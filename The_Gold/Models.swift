//
//  Models.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import Foundation

enum MuscleGroup: String, CaseIterable, Identifiable, Codable {
    case chest = "Brust"
    case legs = "Beine"
    case back = "Ruecken"
    case shoulders = "Schulter"
    case arms = "Arme"
    case core = "Bauch"

    var id: String { rawValue }
}

// Exercise speichert eine einezelne Ubung
// Fuer Krafttraining werden Saetze, Wiederholungen und Gewicht genutzt
// Bei Cardio wirds reps als Dauer in Minuten verwendet
struct Exercise: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var muscleGroup: MuscleGroup
    var sets: Int
    var reps: Int
    var weight: Double // in kg

    init(
        id: UUID = UUID(),
        name: String,
        muscleGroup: MuscleGroup = .chest,
        sets: Int,
        reps: Int,
        weight: Double
    ) {
        self.id = id
        self.name = name
        self.muscleGroup = muscleGroup
        self.sets = sets
        self.reps = reps
        self.weight = weight
    }
}

// Workoout fasst mehrere Uebungen zusammen
// Ein Workout besitzt einen Namen, ein Datum, optionale Notizen und eine Uebungsliste
struct Workout: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var date: Date
    var exercises: [Exercise]
    var notes: String

    init(id: UUID = UUID(), name: String, date: Date = Date(), exercises: [Exercise] = [], notes: String = "") {
        self.id = id
        self.name = name
        self.date = date
        self.exercises = exercises
        self.notes = notes
    }
}

// Habit beschreibt eine tägliche Gewohnheit.
// completedDateStrings speichert, an welchen Tagen die Gewohnheit erledigt wurde.
struct Habit: Identifiable, Codable {
    let id: UUID
    var name: String
    var completedDateStrings: Set<String>

    init(id: UUID = UUID(), name: String, completedDateStrings: Set<String> = []) {
        self.id = id
        self.name = name
        self.completedDateStrings = completedDateStrings
    }

    // Prueft, ob die Gewohnheit an einem bestimmten Tag erledigt wurde.
    func isCompleted(on date: Date) -> Bool {
        completedDateStrings.contains(Habit.dateString(for: date))
    }

    static func dateString(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.string(from: date)
    }
}

// WaterEntry speichert eine einzelne Wassermenge mit Datum.
// Dadurch kann die App berechnen, wie viel Wasser heute getrunken wurde.
struct WaterEntry: Identifiable, Codable {
    let id: UUID
    var amountMl: Int
    var date: Date

    init(id: UUID = UUID(), amountMl: Int, date: Date = Date()) {
        self.id = id
        self.amountMl = amountMl
        self.date = date
    }
}

struct UserProfile: Codable {
    var name: String
    var dailyWaterGoalMl: Int
    var weeklyWorkoutGoal: Int
}
