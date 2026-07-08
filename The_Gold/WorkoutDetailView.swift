//
//  WorkoutDetailView.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import SwiftUI

// WorkoutDetailView zeigt die Details eines einzelnen Workouts.
// Hier koennen Uebungen protokolliert, bearbeitet oder gelöscht werden.
struct WorkoutDetailView: View {
    @EnvironmentObject private var appData: AppData
    @Environment(\.dismiss) private var dismiss
    @State var workout: Workout

    @State private var isShowingAddExercise = false
    @State private var isShowingEditSheet = false
    @State private var isShowingDeleteConfirmation = false

    var body: some View {
        List {
            Section("Uebungen") {
                if workout.exercises.isEmpty {
                    Text("Noch keine Uebungen protokolliert.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(workout.exercises) { exercise in
                        NavigationLink {
                            if let index = workout.exercises.firstIndex(where: { $0.id == exercise.id }) {
                                EditExerciseView(
                                    exercise: $workout.exercises[index],
                                    isCardioWorkout: workout.name.lowercased().contains("cardio")
                                )
                            }
                        } label: {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(exercise.name)
                                    .font(.headline)

                                if workout.name.lowercased().contains("cardio") {
                                    Text("\(exercise.reps) Minuten")
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                } else {
                                    Text(exerciseDetailText(for: exercise))
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                    .onDelete(perform: deleteExercise)
                }
            }

            if !workout.notes.isEmpty {
                Section("Notizen") {
                    Text(workout.notes)
                }
            }
        }
        .navigationTitle(workout.name)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu {
                    Button {
                        isShowingAddExercise = true
                    } label: {
                        Label("Uebung protokollieren", systemImage: "plus")
                    }

                    Button {
                        isShowingEditSheet = true
                    } label: {
                        Label("Workout bearbeiten", systemImage: "pencil")
                    }

                    Button(role: .destructive) {
                        isShowingDeleteConfirmation = true
                    } label: {
                        Label("Workout loeschen", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis.circle")
                }
            }
        }
        .sheet(isPresented: $isShowingAddExercise) {
            AddExerciseView(workout: $workout)
        }
        .sheet(isPresented: $isShowingEditSheet) {
            EditWorkoutView(workout: $workout)
        }
        .confirmationDialog(
            "Workout wirklich loeschen?",
            isPresented: $isShowingDeleteConfirmation,
            titleVisibility: .visible
        ) {
            Button("Loeschen", role: .destructive) {
                appData.deleteWorkout(workout)
                dismiss()
            }

            Button("Abbrechen", role: .cancel) {}
        }
        .onChange(of: workout) { _, updatedWorkout in
            appData.updateWorkout(updatedWorkout)
        }
    }
// Loescht nure die per Swipe ausgewaehlten Uebungen aus diesem Workout
    private func deleteExercise(at offsets: IndexSet) {
        workout.exercises.remove(atOffsets: offsets)
    }

// Erstellt den Beschreibungstext fuer eine Kraftuebung
    private func exerciseDetailText(for exercise: Exercise) -> String {
        "\(exercise.muscleGroup.rawValue) · \(exercise.sets) Saetze x \(exercise.reps) Wdh. · \(exercise.weight) kg"
    }
}
