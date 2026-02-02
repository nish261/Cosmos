import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var taskStore: TaskStore
    @State private var showingResetConfirmation = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("SETTINGS")
                    .font(.system(.title2, design: .serif))
                    .foregroundColor(.cosmicGold)
                    .frame(maxWidth: .infinity, alignment: .center)

                // App Info
                SettingsSection(title: "App Info") {
                    SettingsRow(label: "Version", value: "1.0.0 (Phase 2)")
                    SettingsRow(label: "Build", value: "2026.02.02")
                }

                // Data Management
                SettingsSection(title: "Data") {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Reset All Data")
                                .foregroundColor(.white)
                            Text("Clears user profile, tasks, and history")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.6))
                        }

                        Spacer()

                        Button("Reset") {
                            showingResetConfirmation = true
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.red)
                    }
                }

                // Task Settings
                SettingsSection(title: "Tasks") {
                    HStack {
                        Text("Tasks Today")
                            .foregroundColor(.white)
                        Spacer()
                        Text("\(taskStore.tasks.count)")
                            .foregroundColor(.cosmicGold)
                    }

                    HStack {
                        Text("Completed")
                            .foregroundColor(.white)
                        Spacer()
                        Text("\(taskStore.tasks.filter { $0.isCompleted }.count)")
                            .foregroundColor(.cosmicGold)
                    }

                    HStack {
                        Text("Focus Time Today")
                            .foregroundColor(.white)
                        Spacer()
                        Text("\(taskStore.focusTimeToday) min")
                            .foregroundColor(.cosmicGold)
                    }
                }

                // About
                SettingsSection(title: "About Cosmic OS") {
                    Text("A personal operating system aligned with your cosmic essence. Integrates astrology, I Ching, Tarot, and planetary hours for intentional living.")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                        .lineSpacing(4)
                }

                // Links
                SettingsSection(title: "Resources") {
                    Button(action: {
                        NSWorkspace.shared.open(URL(string: "https://github.com/nish261/Cosmos")!)
                    }) {
                        HStack {
                            Image(systemName: "link")
                            Text("GitHub Repository")
                        }
                        .foregroundColor(.cosmicTeal)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding()
        }
        .frame(width: 450, height: 600)
        .background(Color.cosmicBackground)
        .alert("Reset All Data?", isPresented: $showingResetConfirmation) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                resetAllData()
            }
        } message: {
            Text("This will delete your user profile, all tasks, and clear your focus time. This action cannot be undone.")
        }
    }

    func resetAllData() {
        UserStore.shared.clearUser()
        taskStore.tasks.removeAll()
        taskStore.focusTimeToday = 0

        // Force app to restart onboarding
        NSApp.keyWindow?.close()
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    let content: Content

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.cosmicGold.opacity(0.8))
                .tracking(1)

            VStack(alignment: .leading, spacing: 8) {
                content
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.05))
            )
        }
    }
}

struct SettingsRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.white)
            Spacer()
            Text(value)
                .foregroundColor(.cosmicGold)
        }
    }
}
