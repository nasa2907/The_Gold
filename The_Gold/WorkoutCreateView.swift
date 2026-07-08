//
//  WorkoutCreateView.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import SwiftUI

// WorkoutCreateView setzt den Use Case Workout erstellen um.
// Der Benutzer kann eine oder mehrere Kategorien auswaehlen oder ueber Andere einen eigenen Namen eingeben.
struct WorkoutCreateView: View {
    @EnvironmentObject private var appData: AppData
    @Environment(\.dismiss) private var dismiss

    @State private var selectedCategories: Set<String> = []
    @State private var customWorkoutName: String = ""
    @State private var date: Date = Date()
    @State private var notes: String = ""

    private let workoutCategories = [
        "Brust",
        "Bizeps",
        "Trizeps",
        "Beine",
        "Ruecken",
        "Schultern",
        "Bauch",
        "Cardio",
        "Andere"
    ]

    private var isOtherSelected: Bool {
        selectedCategories.contains("Andere")
    }

// Erstellt den Workout-Namen aus den ausgewaehlten Kategorien.
// Wenn Andere gewaehlt wurde, wird der manuelle Name verwendet.
    private var workoutName: String {
        if isOtherSelected {
            return customWorkoutName.trimmingCharacters(in: .whitespaces)
        }

        return selectedCategories.sorted().joined(separator: ", ")
    }

    private var isSaveDisabled: Bool {
        workoutName.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Workout Kategorie") {
                    ForEach(workoutCategories, id: \.self) { category in
                        Button {
                            if category == "Andere" {
                                selectedCategories = ["Andere"]
                            } else {
                                selectedCategories.remove("Andere")

                                if selectedCategories.contains(category) {
                                    selectedCategories.remove(category)
                                } else {
                                    selectedCategories.insert(category)
                                }
                            }
                        } label: {
                            HStack {
                                Text(category)
                                Spacer()
                                if selectedCategories.contains(category) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.green)
                                } else {
                                    Image(systemName: "circle")
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                        .foregroundStyle(.primary)
                    }
                }

                Section("Details") {
                    if isOtherSelected {
                        TextField("Name des Workouts", text: $customWorkoutName)
                    }

                    DatePicker("Datum", selection: $date, displayedComponents: .date)

                    if !workoutName.isEmpty {
                        Text("Workout: \(workoutName)")
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Notizen") {
                    TextField("Optionale Notizen", text: $notes, axis: .vertical)
                }
            }
            .navigationTitle("Workout erstellen")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Speichern") {
                        let workout = Workout(name: workoutName, date: date, notes: notes)
                        appData.addWorkout(workout)
                        dismiss()
                    }
                    .disabled(isSaveDisabled)
                }
            }
        }
    }
}

#Preview {
    WorkoutCreateView()
        .environmentObject(AppData())
}
