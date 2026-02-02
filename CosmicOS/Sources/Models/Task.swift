import Foundation

struct CosmicTask: Identifiable, Codable {
    let id: UUID
    var title: String
    var isCompleted: Bool
    var timeEstimate: Int // in minutes
    var category: TaskCategory
    var essenceAlignment: Double // 0.0 to 1.0
    var createdAt: Date
    var completedAt: Date?
    
    init(
        id: UUID = UUID(),
        title: String,
        isCompleted: Bool = false,
        timeEstimate: Int = 30,
        category: TaskCategory = .work,
        essenceAlignment: Double = 0.5,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
        self.timeEstimate = timeEstimate
        self.category = category
        self.essenceAlignment = essenceAlignment
        self.createdAt = createdAt
    }
}

enum TaskCategory: String, Codable, CaseIterable {
    case work = "Work"
    case personal = "Personal"
    case creative = "Creative"
    case health = "Health"
    
    var icon: String {
        switch self {
        case .work: return "briefcase.fill"
        case .personal: return "person.fill"
        case .creative: return "paintbrush.fill"
        case .health: return "heart.fill"
        }
    }
}

struct TaskOracle {
    let completionForecast: String
    let essenceScore: String
    let cosmicWeather: String
    let unlockPreview: String
    let skipConsequence: String
    let energyForecast: String
    let trapWarning: String?
    
    static func generate(tasks: [CosmicTask], user: User?) -> TaskOracle {
        let completedCount = tasks.filter { !$0.isCompleted }.count
        let totalTime = tasks.filter { !$0.isCompleted }.reduce(0) { $0 + $1.timeEstimate }
        let avgAlignment = tasks.filter { !$0.isCompleted }.map { $0.essenceAlignment }.reduce(0, +) / Double(max(tasks.count, 1))
        
        let freeTimeEarned = Double(totalTime) * avgAlignment / 60.0
        
        return TaskOracle(
            completionForecast: "You'll end the day at \(Int((1.0 - Double(totalTime) / 480.0) * 100))% energy — \(totalTime < 240 ? "sustainable" : "pushing hard")",
            essenceScore: "\(Int(avgAlignment * 5))/5 tasks align with your essence — \(avgAlignment > 0.7 ? "strong output day" : "mixed energy")",
            cosmicWeather: generateCosmicWeather(),
            unlockPreview: "Completing all tasks unlocks \(String(format: "%.1f", freeTimeEarned)) hours free time",
            skipConsequence: generateSkipWarning(user: user),
            energyForecast: "Estimated \(totalTime < 180 ? "light" : totalTime < 360 ? "moderate" : "heavy") energy expenditure",
            trapWarning: generateTrapWarning(user: user, taskLoad: totalTime)
        )
    }
    
    private static func generateCosmicWeather() -> String {
        // Simplified - would connect to actual planetary data
        let hour = Calendar.current.component(.hour, from: Date())
        if hour < 12 {
            return "Morning energy favors planning and communication"
        } else if hour < 17 {
            return "Afternoon peak for focused execution"
        } else {
            return "Evening energy best for completion and review"
        }
    }
    
    private static func generateSkipWarning(user: User?) -> String {
        guard let essence = user?.essence.primaryPlanet else {
            return "Unfinished tasks create mental weight"
        }
        
        switch essence {
        case .sun:
            return "Incomplete tasks dim your shine — ego takes a hit"
        case .moon:
            return "Unfinished business creates emotional turbulence"
        case .mars:
            return "Incomplete tasks = lost momentum — harder to restart"
        case .mercury:
            return "Mental clutter multiplies — anxiety follows"
        case .jupiter:
            return "Overcommitment without delivery erodes your optimism"
        case .venus:
            return "Guilt disrupts your ability to enjoy free time"
        case .saturn:
            return "Self-criticism intensifies with uncompleted commitments"
        }
    }
    
    private static func generateTrapWarning(user: User?, taskLoad: Int) -> String? {
        guard let essence = user?.essence.primaryPlanet, taskLoad > 360 else {
            return nil
        }
        
        switch essence {
        case .sun:
            return "Heavy load + Sun type = burnout risk. Ego won't save you."
        case .moon:
            return "Emotional instability likely under this load. Structure your breaks."
        case .mars:
            return "You'll push through but burnout follows. Pace yourself."
        case .mercury:
            return "Overthinking + heavy load = paralysis. Action over perfection."
        case .jupiter:
            return "You've overcommitted. Jupiter's optimism needs reality checks."
        case .venus:
            return "This load will drain your joy. Balance work with beauty."
        case .saturn:
            return "Perfectionism under pressure = self-punishment. Good enough is good enough."
        }
    }
}
