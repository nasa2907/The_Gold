//
//  WorkoutListView.swift
//  The_Gold
//
//  Created by nasa2907 on 02.07.26.
//

import SwiftUI

// WorkoutListView zeigt den Trainingsverlauf an.
// Von hier aus kann der Benutzer neue Workouts erstellen oder bestehende Workouts oeffnen.
struct WorkoutListView: View {
    @EnvironmentObject private var appData: AppData
    @State private var isShowingCreateSheet = false

    var body: some View {
        NavigationStack {
            Group {
                if appData.workouts.isEmpty {
                    emptyState
                } else {
                    List {
                        ForEach(appData.workouts.sorted(by: { $0.date > $1.date })) { workout in
                            NavigationLink {
                                WorkoutDetailView(workout: workout)
                            } label: {
                                WorkoutRow(workout: workout)
                            }
                        }
                        .onDelete(perform: deleteWorkouts)
                    }
                }
            }
            .navigationTitle("Trainingsverlauf")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingCreateSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $isShowingCreateSheet) {
                WorkoutCreateView()
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 12) {
            Image(systemName: "figure.strengthtraining.traditional")
                .font(.system(size: 40))
                .foregroundStyle(.secondary)
            Text("Noch keine Workouts")
                .font(.headline)
            Text("Tippe auf +, um dein erstes Workout zu erstellen.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }

// Loescht nur die ausgewaehlten Workouts.
// Die IDs werden genutzt, weil die Liste sortiert angezeigt wird.
    private func deleteWorkouts(at offsets: IndexSet) {
        let sorted = appData.workouts.sorted(by: { $0.date > $1.date })
        let idsToDelete = offsets.map { sorted[$0].id }
        appData.workouts.removeAll { idsToDelete.contains($0.id) }
    }
}

private struct WorkoutRow: View {
    let workout: Workout

// Ordnet den deutschen Workout-Kategorien die passenden Bildnamen aus Assets zu
    private var workoutImageNames: [String] {
        let name = workout.name.lowercased()

        var images: [String] = []

        if name.contains("brust") { images.append("Chest") }
        if name.contains("bizeps") { images.append("Bicep") }
        if name.contains("trizeps") { images.append("Tricep") }
        if name.contains("ruecken") || name.contains("ruecken") { images.append("Back") }
        if name.contains("beine") { images.append("Legs") }
        if name.contains("schultern") { images.append("Shoulder") }
        if name.contains("bauch") { images.append("Abs") }
        if name.contains("cardio") { images.append("Cardio") }
        if name.contains("andere") { images.append("Andere") }

        return images.isEmpty ? ["Andere"] : images
    }

    var body: some View {
        HStack(spacing: 12) {
            HStack(spacing: -10) {
                ForEach(workoutImageNames, id: \.self) { imageName in
                    Image(imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 48, height: 48)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(.orange, lineWidth: 1)
                        )
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(workout.name)
                    .font(.headline)

                Text("\(workout.exercises.count) Uebungen · \(workout.date.formatted(date: .abbreviated, time: .omitted))")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    WorkoutListView()
        .environmentObject(AppData())
}
