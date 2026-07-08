//
//  EditExerciseView.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import SwiftUI

struct EditExerciseView: View {
    @Binding var exercise: Exercise
    let isCardioWorkout: Bool

    var body: some View {
        Form {
            if isCardioWorkout {
                TextField("Aktivität", text: $exercise.name)

                Stepper("Dauer: \(exercise.reps) Minuten", value: $exercise.reps, in: 1...300)
            } else {
                TextField("Uebungsname", text: $exercise.name)

                Picker("Muskelgruppe", selection: $exercise.muscleGroup) {
                    ForEach(MuscleGroup.allCases) { group in
                        Text(group.rawValue).tag(group)
                    }
                }

                Stepper("Saetze: \(exercise.sets)", value: $exercise.sets, in: 1...10)
                Stepper("Wiederholungen: \(exercise.reps)", value: $exercise.reps, in: 1...50)

                HStack {
                    Text("Gewicht (kg)")
                    Spacer()
                    TextField("kg", value: $exercise.weight, format: .number)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 80)
                }
            }
        }
        .navigationTitle(isCardioWorkout ? "Cardio bearbeiten" : "Uebung bearbeiten")
    }
}
