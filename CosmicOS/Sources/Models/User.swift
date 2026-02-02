import Foundation

struct User: Codable, Identifiable {
    let id: UUID
    let name: String
    let birthInfo: BirthInfo
    let essence: EssenceProfile
    
    var essenceSymbol: String {
        essence.primaryPlanet.symbol
    }
}

struct BirthInfo: Codable {
    let name: String
    let date: Date
    let time: Date
    let location: String
}

struct EssenceProfile: Codable {
    let primaryPlanet: Planet
    let secondaryPlanets: [Planet]
    let archetype: String
    let description: String
    let strengths: [String]
    let traps: [String]
    let howYouWin: String
}

enum Planet: String, Codable {
    case sun = "Sun"
    case moon = "Moon"
    case mars = "Mars"
    case mercury = "Mercury"
    case jupiter = "Jupiter"
    case venus = "Venus"
    case saturn = "Saturn"
    
    var symbol: String {
        switch self {
        case .sun: return "☉"
        case .moon: return "☽"
        case .mars: return "♂"
        case .mercury: return "☿"
        case .jupiter: return "♃"
        case .venus: return "♀"
        case .saturn: return "♄"
        }
    }
    
    var color: String {
        switch self {
        case .sun: return "gold"
        case .moon: return "silver"
        case .mars: return "red"
        case .mercury: return "teal"
        case .jupiter: return "purple"
        case .venus: return "pink"
        case .saturn: return "gray"
        }
    }
}

// Essence Type Definitions
struct EssenceType {
    static func sunType() -> EssenceProfile {
        EssenceProfile(
            primaryPlanet: .sun,
            secondaryPlanets: [],
            archetype: "The Creator-Leader",
            description: "You are hardwired to create and shine. Your essence is generative — you don't follow paths, you make them. Leadership isn't a choice for you, it's a byproduct of your nature. You win by being seen, by creating boldly, by inspiring through your output.",
            strengths: [
                "Natural creative force",
                "Leadership without trying",
                "Confidence that inspires others",
                "Ability to generate momentum",
                "Charisma and presence"
            ],
            traps: [
                "Ego attachment to being special",
                "Burnout from overextension",
                "Needing constant validation",
                "Difficulty with collaboration",
                "Pride blocking growth"
            ],
            howYouWin: "You win by creating boldly and leading naturally. Perfection is your enemy — output and visibility are your medicine."
        )
    }
    
    static func moonType() -> EssenceProfile {
        EssenceProfile(
            primaryPlanet: .moon,
            secondaryPlanets: [],
            archetype: "The Intuitive Nurturer",
            description: "You are hardwired to feel and respond. Your essence is receptive — you absorb the emotional weather around you and instinctively know what's needed. You win through emotional intelligence, connection, and creating safety for others.",
            strengths: [
                "Deep emotional intelligence",
                "Intuitive understanding of needs",
                "Natural nurturing ability",
                "Creates safe spaces for others",
                "Highly adaptable"
            ],
            traps: [
                "Emotional overwhelm and instability",
                "Absorbing others' energy destructively",
                "Codependency patterns",
                "Difficulty with boundaries",
                "Mood swings disrupting momentum"
            ],
            howYouWin: "You win by honoring your emotional truth and creating structures that support it. Your feelings are data, not chaos — learn to stabilize them."
        )
    }
    
    static func marsType() -> EssenceProfile {
        EssenceProfile(
            primaryPlanet: .mars,
            secondaryPlanets: [],
            archetype: "The Warrior-Doer",
            description: "You are hardwired for action and conquest. Your essence is kinetic — you need to move, compete, and push through obstacles. Stillness feels like death. You win through decisive action, competition, and physical momentum.",
            strengths: [
                "Decisive action without overthinking",
                "Thrives in competition",
                "High energy and drive",
                "Cuts through obstacles",
                "Natural courage"
            ],
            traps: [
                "Aggression and conflict-seeking",
                "Burnout from constant pushing",
                "Impatience destroying relationships",
                "Acting before thinking",
                "Difficulty with rest"
            ],
            howYouWin: "You win by moving fast and staying in motion. Analysis paralysis is poison — your power is in your action."
        )
    }
    
    static func mercuryType() -> EssenceProfile {
        EssenceProfile(
            primaryPlanet: .mercury,
            secondaryPlanets: [],
            archetype: "The Connector-Thinker",
            description: "You are hardwired to connect dots and communicate. Your essence is mercurial — quick, curious, constantly processing information. You win through ideas, communication, and making connections others miss.",
            strengths: [
                "Rapid information processing",
                "Natural communication ability",
                "Connects disparate ideas",
                "Adaptable and versatile",
                "Quick learner"
            ],
            traps: [
                "Overthinking and analysis paralysis",
                "Scattered focus and distraction",
                "Mental anxiety and restlessness",
                "Starting many things, finishing few",
                "Communication without action"
            ],
            howYouWin: "You win by channeling your brilliance into focused output. Your scattered nature is a feature — learn to direct it."
        )
    }
    
    static func jupiterType() -> EssenceProfile {
        EssenceProfile(
            primaryPlanet: .jupiter,
            secondaryPlanets: [],
            archetype: "The Optimist-Expander",
            description: "You are hardwired to grow and believe. Your essence is expansive — you see possibilities where others see limits. You win through optimism, teaching, and constant expansion.",
            strengths: [
                "Natural optimism and faith",
                "Ability to see the big picture",
                "Teaching and guiding others",
                "Expansion mindset",
                "Generous and abundant"
            ],
            traps: [
                "Blind optimism ignoring reality",
                "Overcommitment and overextension",
                "Avoiding necessary details",
                "Promising more than can be delivered",
                "Excess and indulgence"
            ],
            howYouWin: "You win by believing big and acting bigger. Your optimism is power — balance it with grounded action."
        )
    }
    
    static func venusType() -> EssenceProfile {
        EssenceProfile(
            primaryPlanet: .venus,
            secondaryPlanets: [],
            archetype: "The Artist-Lover",
            description: "You are hardwired for beauty and connection. Your essence is aesthetic — you need harmony, beauty, and relationship to feel alive. You win through creating beauty and authentic connection.",
            strengths: [
                "Natural aesthetic sense",
                "Creates harmony and beauty",
                "Deep relational intelligence",
                "Artistic and creative",
                "Draws people in naturally"
            ],
            traps: [
                "Pleasure-seeking over purpose",
                "Avoidance of necessary conflict",
                "Laziness and complacency",
                "Codependent relationships",
                "Beauty over substance"
            ],
            howYouWin: "You win by creating beauty and honoring your need for pleasure. Balance aesthetics with action."
        )
    }
    
    static func saturnType() -> EssenceProfile {
        EssenceProfile(
            primaryPlanet: .saturn,
            secondaryPlanets: [],
            archetype: "The Builder-Master",
            description: "You are hardwired for structure and mastery. Your essence is disciplined — you need to build, persist, and master your craft. You win through consistency, discipline, and long-term thinking.",
            strengths: [
                "Discipline and structure",
                "Long-term thinking",
                "Mastery through persistence",
                "Builds lasting foundations",
                "Resilience and endurance"
            ],
            traps: [
                "Rigidity and inflexibility",
                "Self-criticism and harshness",
                "Isolation and loneliness",
                "Fear blocking growth",
                "Perfectionism preventing action"
            ],
            howYouWin: "You win by building slowly and mastering deeply. Your patience is power — don't let fear freeze you."
        )
    }
}
