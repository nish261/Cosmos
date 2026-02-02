import SwiftUI

struct MainView: View {
    @StateObject private var userStore = UserStore.shared
    @StateObject private var taskStore = TaskStore()
    @State private var showingOnboarding = false
    
    var body: some View {
        ZStack {
            if userStore.currentUser == nil {
                OnboardingView()
            } else {
                DashboardView()
                    .environmentObject(taskStore)
            }
        }
        .frame(width: 350, height: 500)
        .background(Color.cosmicBackground)
    }
}

struct DashboardView: View {
    @EnvironmentObject var taskStore: TaskStore
    @StateObject private var oracleStore = OracleStore()
    @State private var showingSettings = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HeaderView(showingSettings: $showingSettings)
            
            Divider().background(Color.cosmicAccent.opacity(0.3))
            
            ScrollView {
                VStack(spacing: 16) {
                    // Oracle Section
                    OracleCard(oracle: oracleStore.todaysOracle)
                        .padding(.horizontal)
                        .padding(.top)
                    
                    // Cosmic Tools
                    CosmicToolsBar()
                        .padding(.horizontal)
                    
                    // Tasks Section
                    TasksSection()
                        .padding(.horizontal)
                    
                    // Energy & Free Time
                    EnergySection()
                        .padding(.horizontal)
                        .padding(.bottom)
                }
            }
            
            Divider().background(Color.cosmicAccent.opacity(0.3))
            
            // Focus Button
            FocusButtonBar()
        }
    }
}

struct HeaderView: View {
    @Binding var showingSettings: Bool
    @StateObject private var userStore = UserStore.shared
    @EnvironmentObject var taskStore: TaskStore

    var body: some View {
        HStack {
            // Essence Symbol
            Text(userStore.currentUser?.essenceSymbol ?? "☉")
                .font(.title2)

            Text("COSMIC OS")
                .font(.system(.headline, design: .serif))
                .foregroundColor(.cosmicGold)

            Spacer()

            Button(action: { showingSettings.toggle() }) {
                Image(systemName: "gearshape.fill")
                    .foregroundColor(.cosmicAccent)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding()
        .sheet(isPresented: $showingSettings) {
            SettingsView()
                .environmentObject(taskStore)
        }
    }
}

// Color Extensions
extension Color {
    static let cosmicBackground = Color(red: 0.05, green: 0.05, blue: 0.08)
    static let cosmicGold = Color(red: 0.85, green: 0.70, blue: 0.35)
    static let cosmicAccent = Color(red: 0.45, green: 0.35, blue: 0.75)
    static let cosmicTeal = Color(red: 0.35, green: 0.65, blue: 0.65)
}
