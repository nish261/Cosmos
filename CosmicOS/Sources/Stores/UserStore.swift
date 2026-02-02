import Foundation
import Combine

class UserStore: ObservableObject {
    static let shared = UserStore()
    
    @Published var currentUser: User?
    
    private let userDefaultsKey = "cosmicOS_currentUser"
    
    init() {
        loadUser()
    }
    
    func saveUser(_ user: User) {
        currentUser = user
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
    
    func loadUser() {
        if let data = UserDefaults.standard.data(forKey: userDefaultsKey),
           let user = try? JSONDecoder().decode(User.self, from: data) {
            currentUser = user
        }
    }
    
    func clearUser() {
        currentUser = nil
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
}

class TaskStore: ObservableObject {
    @Published var tasks: [CosmicTask] = []
    @Published var completedToday: Int = 0
    @Published var focusTimeToday: Int = 0 // in minutes
    
    private let tasksKey = "cosmicOS_tasks"
    
    init() {
        loadTasks()
    }
    
    func addTask(_ task: CosmicTask) {
        tasks.append(task)
        saveTasks()
    }
    
    func toggleTask(_ task: CosmicTask) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].isCompleted.toggle()
            if tasks[index].isCompleted {
                tasks[index].completedAt = Date()
                completedToday += 1
            }
            saveTasks()
        }
    }
    
    func deleteTask(_ task: CosmicTask) {
        tasks.removeAll { $0.id == task.id }
        saveTasks()
    }
    
    func taskOracle(for user: User?) -> TaskOracle {
        return TaskOracle.generate(tasks: tasks, user: user)
    }
    
    private func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: tasksKey)
        }
    }
    
    private func loadTasks() {
        if let data = UserDefaults.standard.data(forKey: tasksKey),
           let decoded = try? JSONDecoder().decode([CosmicTask].self, from: data) {
            // Filter to today's tasks only
            let today = Calendar.current.startOfDay(for: Date())
            tasks = decoded.filter { task in
                Calendar.current.isDate(task.createdAt, inSameDayAs: today)
            }
        }
    }
}

class OracleStore: ObservableObject {
    @Published var todaysOracle: DailyOracle?
    
    init() {
        generateOracle()
    }
    
    func generateOracle() {
        guard let user = UserStore.shared.currentUser else { return }
        todaysOracle = DailyOracle.generate(for: user)
    }
}
