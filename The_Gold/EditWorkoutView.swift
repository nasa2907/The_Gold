import SwiftUI

struct EditWorkoutView: View {
    @Binding var workout: Workout
    @Environment(\.dismiss) private var dismiss

    @State private var selectedCategories: Set<String> = []
    @State private var customWorkoutName: String = ""
    @State private var date: Date = Date()
    @State private var notes: String = ""

    private let workoutCategories = [
        "Brust",
        "Bizeps",
        "Trizeps",
        "Rücken",
        "Beine",
        "Schultern",
        "Bauch",
        "Cardio",
        "Andere"
    ]

    private var isOtherSelected: Bool {
        selectedCategories.contains("Andere")
    }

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
            .navigationTitle("Workout bearbeiten")
            .onAppear {
                date = workout.date
                notes = workout.notes
                setupSelectedCategories()
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") { dismiss() }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Speichern") {
                        workout.name = workoutName
                        workout.date = date
                        workout.notes = notes
                        dismiss()
                    }
                    .disabled(isSaveDisabled)
                }
            }
        }
    }

    private func setupSelectedCategories() {
        let parts = workout.name
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespaces) }

        let known = Set(parts.filter { workoutCategories.contains($0) && $0 != "Andere" })

        if known.isEmpty {
            selectedCategories = ["Andere"]
            customWorkoutName = workout.name
        } else {
            selectedCategories = known
            customWorkoutName = ""
        }
    }
}
