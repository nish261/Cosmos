import SwiftUI

struct OracleCard: View {
    let oracle: DailyOracle?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("TODAY'S ORACLE")
                .font(.system(.caption, design: .serif))
                .foregroundColor(.cosmicGold.opacity(0.8))
                .tracking(2)
            
            if let oracle = oracle {
                Text(oracle.message)
                    .font(.system(.body, design: .serif))
                    .foregroundColor(.white)
                    .italic()
                    .lineSpacing(4)
            } else {
                Text("Calculating cosmic guidance...")
                    .font(.system(.body, design: .serif))
                    .foregroundColor(.white.opacity(0.6))
                    .italic()
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.cosmicAccent.opacity(0.2))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.cosmicGold.opacity(0.3), lineWidth: 1)
                )
        )
    }
}

struct CosmicToolsBar: View {
    @State private var showingMoon = false
    @State private var showingIChing = false
    @State private var showingTarot = false
    @State private var showingPlanetaryHours = false

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 16) {
                CosmicToolButton(
                    icon: "☽",
                    label: "Moon",
                    action: { showingMoon.toggle() }
                )

                CosmicToolButton(
                    icon: "☯",
                    label: "I Ching",
                    action: { showingIChing.toggle() }
                )

                CosmicToolButton(
                    icon: "🎴",
                    label: "Tarot",
                    action: { showingTarot.toggle() }
                )
            }

            HStack(spacing: 16) {
                CosmicToolButton(
                    icon: "⏰",
                    label: "Hours",
                    action: { showingPlanetaryHours.toggle() }
                )

                Spacer()
                    .frame(maxWidth: .infinity)
            }
        }
        .sheet(isPresented: $showingMoon) {
            MoonPhaseView()
        }
        .sheet(isPresented: $showingIChing) {
            IChingView()
        }
        .sheet(isPresented: $showingTarot) {
            TarotView()
        }
        .sheet(isPresented: $showingPlanetaryHours) {
            PlanetaryHoursView()
        }
    }
}

struct CosmicToolButton: View {
    let icon: String
    let label: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Text(icon)
                    .font(.title2)
                Text(label)
                    .font(.caption2)
                    .foregroundColor(.white.opacity(0.7))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.white.opacity(0.05))
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct MoonPhaseView: View {
    let moonPhase = MoonPhase.current()
    
    var body: some View {
        VStack(spacing: 24) {
            Text("LUNAR GUIDANCE")
                .font(.system(.title2, design: .serif))
                .foregroundColor(.cosmicGold)
            
            // Moon Visual
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.2))
                    .frame(width: 120, height: 120)
                
                Circle()
                    .fill(Color.white)
                    .frame(width: 120 * moonPhase.illumination, height: 120)
                    .offset(x: moonPhase.illumination < 0.5 ? -30 : 30)
                    .mask(
                        Circle()
                            .frame(width: 120, height: 120)
                    )
            }
            
            VStack(spacing: 8) {
                Text(moonPhase.phase.rawValue)
                    .font(.headline)
                    .foregroundColor(.cosmicGold)
                
                Text("\(Int(moonPhase.illumination * 100))% Illuminated")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
            }
            
            VStack(alignment: .leading, spacing: 12) {
                Text("Action Guidance")
                    .font(.headline)
                    .foregroundColor(.cosmicGold)
                
                Text(moonPhase.actionGuidance)
                    .font(.body)
                    .foregroundColor(.white)
                    .italic()
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.cosmicAccent.opacity(0.2))
            )
            
            Spacer()
        }
        .padding()
        .frame(width: 400, height: 500)
        .background(Color.cosmicBackground)
    }
}
