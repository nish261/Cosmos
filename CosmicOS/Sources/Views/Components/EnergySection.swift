import SwiftUI

struct EnergySection: View {
    @EnvironmentObject var taskStore: TaskStore
    @State private var energyLevel: Double = 1.0
    
    var freeTimeEarned: Double {
        let completedMinutes = taskStore.tasks.filter { $0.isCompleted }.reduce(0) { $0 + $1.timeEstimate }
        let avgAlignment = taskStore.tasks.filter { $0.isCompleted }.map { $0.essenceAlignment }.reduce(0, +) / Double(max(taskStore.tasks.filter { $0.isCompleted }.count, 1))
        return Double(completedMinutes) * avgAlignment / 60.0
    }
    
    var body: some View {
        VStack(spacing: 16) {
            // Energy Meter
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "bolt.fill")
                        .foregroundColor(.cosmicGold)
                    Text("Energy")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                    
                    Spacer()
                    
                    Text("\(Int(energyLevel * 100))%")
                        .font(.caption)
                        .foregroundColor(.white)
                }
                
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.white.opacity(0.1))
                        
                        RoundedRectangle(cornerRadius: 4)
                            .fill(
                                LinearGradient(
                                    colors: energyGradient,
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: geometry.size.width * energyLevel)
                    }
                }
                .frame(height: 8)
            }
            
            // Free Time Unlocked
            HStack {
                Image(systemName: "hourglass")
                    .foregroundColor(.cosmicTeal)
                Text("Free Time Earned:")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                
                Spacer()
                
                Text(String(format: "%.1f hrs", freeTimeEarned))
                    .font(.caption)
                    .foregroundColor(.cosmicTeal)
                    .fontWeight(.bold)
            }
            
            if energyLevel < 0.3 {
                Text("Low energy — consider a break before your next focus block")
                    .font(.caption)
                    .foregroundColor(.red.opacity(0.8))
                    .italic()
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white.opacity(0.05))
        )
        .onAppear {
            updateEnergy()
        }
    }
    
    var energyGradient: [Color] {
        if energyLevel > 0.6 {
            return [Color.green, Color.green.opacity(0.7)]
        } else if energyLevel > 0.3 {
            return [Color.yellow, Color.orange]
        } else {
            return [Color.orange, Color.red]
        }
    }
    
    func updateEnergy() {
        let totalMinutes = taskStore.focusTimeToday
        let energyDrain = Double(totalMinutes) / 480.0 // 8 hours = 100% drain
        energyLevel = max(0, 1.0 - energyDrain)
    }
}

struct FocusButtonBar: View {
    @State private var showingTimer = false
    @State private var showingExpanded = false
    
    var body: some View {
        HStack(spacing: 12) {
            Button(action: { showingTimer.toggle() }) {
                HStack {
                    Image(systemName: "play.fill")
                    Text("Start Focus")
                }
                .foregroundColor(.cosmicBackground)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.cosmicGold)
                )
            }
            .buttonStyle(PlainButtonStyle())
            
            Button(action: { showingExpanded.toggle() }) {
                HStack {
                    Image(systemName: "arrow.up.left.and.arrow.down.right")
                    Text("Expand")
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.cosmicAccent, lineWidth: 1)
                )
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding()
        .sheet(isPresented: $showingTimer) {
            FocusTimerView()
        }
        .sheet(isPresented: $showingExpanded) {
            Text("Expanded View - Coming Soon")
                .frame(width: 800, height: 600)
        }
    }
}

struct FocusTimerView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var taskStore: TaskStore
    
    @State private var timeRemaining: Int = 25 * 60 // 25 minutes
    @State private var isRunning = false
    @State private var timer: Timer?
    @State private var selectedDuration: Int = 25
    
    let durations = [25, 50]
    
    var body: some View {
        VStack(spacing: 32) {
            Text("FOCUS SESSION")
                .font(.system(.title2, design: .serif))
                .foregroundColor(.cosmicGold)
            
            // Timer Display
            ZStack {
                Circle()
                    .stroke(Color.cosmicAccent.opacity(0.3), lineWidth: 8)
                    .frame(width: 200, height: 200)
                
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(Color.cosmicGold, lineWidth: 8)
                    .frame(width: 200, height: 200)
                    .rotationEffect(.degrees(-90))
                    .animation(.linear, value: progress)
                
                VStack(spacing: 4) {
                    Text(timeString)
                        .font(.system(size: 48, weight: .light, design: .monospaced))
                        .foregroundColor(.white)
                    
                    if let currentTask = taskStore.tasks.first(where: { !$0.isCompleted }) {
                        Text(currentTask.title)
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.7))
                            .lineLimit(1)
                    }
                }
            }
            
            // Duration Picker
            if !isRunning {
                Picker("Duration", selection: $selectedDuration) {
                    ForEach(durations, id: \.self) { duration in
                        Text("\(duration) min").tag(duration)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .frame(width: 200)
                .onChange(of: selectedDuration) { newValue in
                    timeRemaining = newValue * 60
                }
            }
            
            // Controls
            HStack(spacing: 24) {
                Button(action: toggleTimer) {
                    Image(systemName: isRunning ? "pause.fill" : "play.fill")
                        .font(.title)
                        .foregroundColor(.cosmicGold)
                        .frame(width: 60, height: 60)
                        .background(
                            Circle()
                                .stroke(Color.cosmicGold, lineWidth: 2)
                        )
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: resetTimer) {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.title2)
                        .foregroundColor(.cosmicAccent)
                }
                .buttonStyle(PlainButtonStyle())
            }
            
            Spacer()
        }
        .padding()
        .frame(width: 400, height: 500)
        .background(Color.cosmicBackground)
        .onDisappear {
            stopTimer()
        }
    }
    
    var progress: Double {
        let totalSeconds = Double(selectedDuration * 60)
        return 1.0 - (Double(timeRemaining) / totalSeconds)
    }
    
    var timeString: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    func toggleTimer() {
        isRunning.toggle()
        
        if isRunning {
            startTimer()
        } else {
            stopTimer()
        }
    }
    
    func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                completeSession()
            }
        }
    }
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    func resetTimer() {
        stopTimer()
        isRunning = false
        timeRemaining = selectedDuration * 60
    }
    
    func completeSession() {
        stopTimer()
        
        // Log focus time
        taskStore.focusTimeToday += selectedDuration
        
        // Play completion sound (if desired)
        NSSound.beep()
        
        // Reset for next session
        isRunning = false
        timeRemaining = selectedDuration * 60
    }
}
