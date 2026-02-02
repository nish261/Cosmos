import Foundation

struct DailyOracle: Codable {
    let date: Date
    let message: String
    let energy: String
    let guidance: [String]
    
    static func generate(for user: User) -> DailyOracle {
        let messages = generateMessages(for: user.essence.primaryPlanet)
        let randomMessage = messages.randomElement() ?? "Follow your essence today."
        
        return DailyOracle(
            date: Date(),
            message: randomMessage,
            energy: generateEnergyForecast(for: user),
            guidance: generateGuidance(for: user)
        )
    }
    
    private static func generateMessages(for planet: Planet) -> [String] {
        switch planet {
        case .sun:
            return [
                "Create something today that only you could make",
                "Your light is needed — shine without apology",
                "Lead by doing, not by announcing",
                "The world needs your unique output"
            ]
        case .moon:
            return [
                "Your feelings are data — listen to them",
                "Create emotional safety for yourself first",
                "What you nurture today will nurture you tomorrow",
                "Trust your intuitive knowing"
            ]
        case .mars:
            return [
                "Action is your medicine — move first, think later",
                "Competition is calling — answer it",
                "Your momentum is your superpower",
                "Push through — you're built for this"
            ]
        case .mercury:
            return [
                "Connect the dots no one else sees",
                "Your ideas need output, not just contemplation",
                "Communication is your weapon — use it",
                "Think fast, move faster"
            ]
        case .jupiter:
            return [
                "Believe bigger than your current reality",
                "Your optimism is contagious — spread it",
                "Expansion requires courage — grow today",
                "Teach what you're learning"
            ]
        case .venus:
            return [
                "Beauty is productivity for you",
                "Create harmony in your space and mind",
                "Pleasure is not frivolous — it's fuel",
                "Connection deepens your work"
            ]
        case .saturn:
            return [
                "Build something that lasts today",
                "Discipline is your superpower",
                "Master one thing rather than dabble in many",
                "Patience is winning, even when it doesn't feel like it"
            ]
        }
    }
    
    private static func generateEnergyForecast(for user: User) -> String {
        // Simplified - would connect to actual moon phase/transits
        let hour = Calendar.current.component(.hour, from: Date())
        
        if hour < 9 {
            return "Morning clarity — use it for planning"
        } else if hour < 14 {
            return "Peak energy window — execute your hardest task"
        } else if hour < 18 {
            return "Afternoon momentum — keep the flow going"
        } else {
            return "Evening wind-down — complete and reflect"
        }
    }
    
    private static func generateGuidance(for user: User) -> [String] {
        let planet = user.essence.primaryPlanet
        
        switch planet {
        case .sun:
            return [
                "Create before you consume",
                "Lead by example today",
                "Your visibility matters"
            ]
        case .moon:
            return [
                "Honor your emotional needs first",
                "Create safety before pushing",
                "Your intuition knows the way"
            ]
        case .mars:
            return [
                "Move your body before deep work",
                "Choose the hard task first",
                "Momentum > perfection"
            ]
        case .mercury:
            return [
                "Write your thoughts down",
                "Connect with someone stimulating",
                "Learn something new"
            ]
        case .jupiter:
            return [
                "Think bigger than you're comfortable with",
                "Share your knowledge",
                "Say yes to expansion"
            ]
        case .venus:
            return [
                "Surround yourself with beauty",
                "Prioritize connection",
                "Make space for pleasure"
            ]
        case .saturn:
            return [
                "Focus on one thing deeply",
                "Build your foundation today",
                "Consistency over intensity"
            ]
        }
    }
}

struct MoonPhase: Codable {
    let phase: Phase
    let illumination: Double
    let nextPhaseDate: Date
    let actionGuidance: String
    
    enum Phase: String, Codable {
        case newMoon = "New Moon"
        case waxingCrescent = "Waxing Crescent"
        case firstQuarter = "First Quarter"
        case waxingGibbous = "Waxing Gibbous"
        case fullMoon = "Full Moon"
        case waningGibbous = "Waning Gibbous"
        case lastQuarter = "Last Quarter"
        case waningCrescent = "Waning Crescent"
    }
    
    static func current() -> MoonPhase {
        // Simplified calculation - real implementation would use Swiss Ephemeris
        let dayInCycle = Calendar.current.component(.day, from: Date()) % 29
        let illumination = abs(sin(Double(dayInCycle) / 29.5 * .pi))
        
        let phase: Phase
        let guidance: String
        
        switch dayInCycle {
        case 0...3:
            phase = .newMoon
            guidance = "Set intentions. Plant seeds. Begin."
        case 4...6:
            phase = .waxingCrescent
            guidance = "Take first action. Build momentum."
        case 7...9:
            phase = .firstQuarter
            guidance = "Push through resistance. Commit."
        case 10...13:
            phase = .waxingGibbous
            guidance = "Refine and adjust. Almost there."
        case 14...16:
            phase = .fullMoon
            guidance = "Culmination. Release. Celebrate."
        case 17...20:
            phase = .waningGibbous
            guidance = "Harvest lessons. Give thanks."
        case 21...23:
            phase = .lastQuarter
            guidance = "Let go. Complete cycles."
        default:
            phase = .waningCrescent
            guidance = "Rest. Reflect. Prepare for new."
        }
        
        return MoonPhase(
            phase: phase,
            illumination: illumination,
            nextPhaseDate: Date().addingTimeInterval(86400 * 3.7),
            actionGuidance: guidance
        )
    }
}
