import SwiftUI


// AddExerciseView setzt den Use Case Workout protokollieren um.
// Bei Cardio werden Aktivitaeten und Dauer gespeichert.
// Bei Krafttraining werden Uebungsname, Muskelgruppe, Sätze, Wiederholungen und Gewicht gespeichert.
struct AddExerciseView: View {
    @Binding var workout: Workout
    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var muscleGroup: MuscleGroup = .chest
    @State private var sets: Int = 3
    @State private var reps: Int = 10
    @State private var weight: Double = 0

    @State private var selectedCardioActivities: Set<String> = []
    @State private var durationMinutes: Int = 30

    private let cardioActivities = [
        "Laufen",
        "Radfahren",
        "Kettlebell-Training",
        "Gehen",
        "Schwimmen",
        "Andere"
    ]

    // Prueft, ob das aktuelle Workout ein Cardio-Workout ist.
    // Danach entscheidet die View, welche Eingabefelder angezeigt werden.
    private var isCardioWorkout: Bool {
        workout.name.lowercased().contains("cardio")
    }

    private var isSaveDisabled: Bool {
        if isCardioWorkout {
            return selectedCardioActivities.isEmpty
        }

        return name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                if isCardioWorkout {
                    Section("Aktivitäten") {
                        ForEach(cardioActivities, id: \.self) { activity in
                            Button {
                                if selectedCardioActivities.contains(activity) {
                                    selectedCardioActivities.remove(activity)
                                } else {
                                    selectedCardioActivities.insert(activity)
                                }
                            } label: {
                                HStack {
                                    Text(activity)
                                    Spacer()
                                    if selectedCardioActivities.contains(activity) {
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

                    Stepper("Dauer: \(durationMinutes) Minuten", value: $durationMinutes, in: 1...300)
                } else {
                    TextField("Uebungsname", text: $name)

                    Picker("Muskelgruppe", selection: $muscleGroup) {
                        ForEach(MuscleGroup.allCases) { group in
                            Text(group.rawValue).tag(group)
                        }
                    }

                    Stepper("Saetze: \(sets)", value: $sets, in: 1...10)
                    Stepper("Wiederholungen: \(reps)", value: $reps, in: 1...50)

                    HStack {
                        Text("Gewicht (kg)")
                        Spacer()
                        TextField("kg", value: $weight, format: .number)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                            .frame(width: 80)
                    }
                }
            }
            .navigationTitle(isCardioWorkout ? "Cardio protokollieren" : "Uebung protokollieren")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") { dismiss() }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Speichern") {
                        if isCardioWorkout {
                            for activity in selectedCardioActivities.sorted() {
                                let cardioExercise = Exercise(
                                    name: activity,
                                    sets: 1,
                                    reps: durationMinutes,
                                    weight: 0
                                )

                                workout.exercises.append(cardioExercise)
                            }

                            dismiss()
                            return
                        }

                        let exercise = Exercise(
                            name: name.trimmingCharacters(in: .whitespaces),
                            muscleGroup: muscleGroup,
                            sets: sets,
                            reps: reps,
                            weight: weight
                        )

                        workout.exercises.append(exercise)
                        dismiss()
                    }
                    .disabled(isSaveDisabled)
                }
            }
        }
    }
}
