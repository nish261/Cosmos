import SwiftUI

struct TasksSection: View {
    @EnvironmentObject var taskStore: TaskStore
    @State private var newTaskTitle = ""
    @State private var showingOracle = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("TODAY'S TASKS")
                    .font(.system(.caption, design: .serif))
                    .foregroundColor(.cosmicGold.opacity(0.8))
                    .tracking(2)
                
                Spacer()
                
                if !taskStore.tasks.isEmpty {
                    Button(action: { showingOracle.toggle() }) {
                        Image(systemName: "crystal.ball")
                            .foregroundColor(.cosmicTeal)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            
            // Task List
            ForEach(taskStore.tasks) { task in
                TaskRow(task: task)
            }
            
            // Add Task Field
            HStack {
                Image(systemName: "plus.circle.fill")
                    .foregroundColor(.cosmicAccent)
                
                TextField("Add task...", text: $newTaskTitle)
                    .textFieldStyle(PlainTextFieldStyle())
                    .foregroundColor(.white)
                    .onSubmit {
                        addTask()
                    }
            }
            .padding(8)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white.opacity(0.05))
            )
        }
        .sheet(isPresented: $showingOracle) {
            TaskOracleView(oracle: taskStore.taskOracle(for: UserStore.shared.currentUser))
        }
    }
    
    func addTask() {
        guard !newTaskTitle.isEmpty else { return }
        
        let essenceAlignment = calculateEssenceAlignment(for: newTaskTitle)
        
        let task = CosmicTask(
            title: newTaskTitle,
            essenceAlignment: essenceAlignment
        )
        
        taskStore.addTask(task)
        newTaskTitle = ""
    }
    
    func calculateEssenceAlignment(for title: String) -> Double {
        // Simplified - would analyze task type and user essence
        // For now, random between 0.3 and 1.0
        return Double.random(in: 0.3...1.0)
    }
}

struct TaskRow: View {
    @EnvironmentObject var taskStore: TaskStore
    let task: CosmicTask
    
    var body: some View {
        HStack(spacing: 12) {
            Button(action: {
                taskStore.toggleTask(task)
            }) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompleted ? .cosmicGold : .white.opacity(0.3))
                    .font(.title3)
            }
            .buttonStyle(PlainButtonStyle())
            
            VStack(alignment: .leading, spacing: 2) {
                Text(task.title)
                    .foregroundColor(task.isCompleted ? .white.opacity(0.5) : .white)
                    .strikethrough(task.isCompleted)
                
                HStack(spacing: 8) {
                    Label("\(task.timeEstimate)m", systemImage: "clock")
                        .font(.caption2)
                        .foregroundColor(.white.opacity(0.5))
                    
                    // Essence Alignment Indicator
                    HStack(spacing: 2) {
                        ForEach(0..<5) { index in
                            Circle()
                                .fill(index < Int(task.essenceAlignment * 5) ? Color.cosmicGold : Color.white.opacity(0.2))
                                .frame(width: 4, height: 4)
                        }
                    }
                }
            }
            
            Spacer()
        }
        .padding(8)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(task.isCompleted ? Color.clear : Color.white.opacity(0.03))
        )
        .contextMenu {
            Button("Delete", role: .destructive) {
                taskStore.deleteTask(task)
            }
        }
    }
}

struct TaskOracleView: View {
    let oracle: TaskOracle
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("TASK ORACLE")
                    .font(.system(.title2, design: .serif))
                    .foregroundColor(.cosmicGold)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                OracleSection(
                    title: "If You Complete These:",
                    items: [
                        oracle.energyForecast,
                        oracle.essenceScore,
                        oracle.cosmicWeather,
                        oracle.unlockPreview
                    ],
                    positive: true
                )
                
                OracleSection(
                    title: "If You Skip or Avoid:",
                    items: [
                        oracle.skipConsequence,
                        oracle.completionForecast
                    ] + (oracle.trapWarning.map { [$0] } ?? []),
                    positive: false
                )
            }
            .padding()
        }
        .frame(width: 450, height: 500)
        .background(Color.cosmicBackground)
    }
}

struct OracleSection: View {
    let title: String
    let items: [String]
    let positive: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundColor(positive ? .cosmicTeal : .red.opacity(0.8))
            
            VStack(alignment: .leading, spacing: 8) {
                ForEach(items, id: \.self) { item in
                    HStack(alignment: .top, spacing: 8) {
                        Text(positive ? "✦" : "⚠")
                            .foregroundColor(positive ? .cosmicGold : .red.opacity(0.8))
                        
                        Text(item)
                            .foregroundColor(.white)
                            .font(.body)
                    }
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill((positive ? Color.cosmicTeal : Color.red).opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke((positive ? Color.cosmicTeal : Color.red).opacity(0.3), lineWidth: 1)
                    )
            )
        }
    }
}
