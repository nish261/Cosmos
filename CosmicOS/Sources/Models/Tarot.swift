import Foundation

struct TarotCard: Codable, Identifiable {
    let id: Int
    let name: String
    let number: Int?
    let arcana: Arcana
    let suit: TarotSuit?
    let uprightMeaning: String
    let reversedMeaning: String
    let keywords: [String]
    let element: String?
    let astrologicalCorrespondence: String?
}

enum Arcana: String, Codable {
    case major = "Major Arcana"
    case minor = "Minor Arcana"
}

enum TarotSuit: String, Codable {
    case wands = "Wands"
    case cups = "Cups"
    case swords = "Swords"
    case pentacles = "Pentacles"

    var element: String {
        switch self {
        case .wands: return "Fire"
        case .cups: return "Water"
        case .swords: return "Air"
        case .pentacles: return "Earth"
        }
    }
}

class TarotService {
    static let shared = TarotService()

    private init() {}

    func drawCard(weightedBy planet: Planet? = nil) -> TarotReading {
        let deck = allCards
        let card = weightedDraw(from: deck, planet: planet)
        let isReversed = Bool.random()

        return TarotReading(
            card: card,
            isReversed: isReversed,
            interpretation: isReversed ? card.reversedMeaning : card.uprightMeaning
        )
    }

    func drawThreeCardSpread(question: String? = nil) -> ThreeCardSpread {
        let deck = allCards.shuffled()
        return ThreeCardSpread(
            past: TarotReading(card: deck[0], isReversed: Bool.random(), interpretation: deck[0].uprightMeaning),
            present: TarotReading(card: deck[1], isReversed: Bool.random(), interpretation: deck[1].uprightMeaning),
            future: TarotReading(card: deck[2], isReversed: Bool.random(), interpretation: deck[2].uprightMeaning),
            question: question
        )
    }

    private func weightedDraw(from deck: [TarotCard], planet: Planet?) -> TarotCard {
        // Weight based on planetary energy
        // For now, simple random
        return deck.randomElement()!
    }

    // MARK: - All 78 Cards

    var allCards: [TarotCard] {
        return majorArcana + minorArcana
    }

    private var majorArcana: [TarotCard] {
        return [
            TarotCard(id: 0, name: "The Fool", number: 0, arcana: .major, suit: nil,
                uprightMeaning: "New beginnings, innocence, spontaneity, free spirit. Leap into the unknown with trust.",
                reversedMeaning: "Recklessness, foolishness, taking unnecessary risks. Naivety without awareness.",
                keywords: ["beginning", "innocence", "adventure", "freedom", "trust"],
                element: "Air", astrologicalCorrespondence: "Uranus"),

            TarotCard(id: 1, name: "The Magician", number: 1, arcana: .major, suit: nil,
                uprightMeaning: "Manifestation, resourcefulness, power, inspired action. You have all the tools you need.",
                reversedMeaning: "Manipulation, poor planning, untapped talents. Power without direction.",
                keywords: ["manifestation", "power", "action", "resourcefulness", "skill"],
                element: "Air", astrologicalCorrespondence: "Mercury"),

            TarotCard(id: 2, name: "The High Priestess", number: 2, arcana: .major, suit: nil,
                uprightMeaning: "Intuition, sacred knowledge, divine feminine, the subconscious mind. Trust your inner voice.",
                reversedMeaning: "Secrets, disconnection from intuition, withdrawal. Ignoring your inner knowing.",
                keywords: ["intuition", "mystery", "subconscious", "wisdom", "inner voice"],
                element: "Water", astrologicalCorrespondence: "Moon"),

            TarotCard(id: 3, name: "The Empress", number: 3, arcana: .major, suit: nil,
                uprightMeaning: "Femininity, beauty, nature, nurturing, abundance. Creation through receptivity.",
                reversedMeaning: "Creative block, dependence, smothering. Neglecting self-care.",
                keywords: ["abundance", "nurturing", "nature", "fertility", "beauty"],
                element: "Earth", astrologicalCorrespondence: "Venus"),

            TarotCard(id: 4, name: "The Emperor", number: 4, arcana: .major, suit: nil,
                uprightMeaning: "Authority, structure, control, father figure. Building solid foundations through discipline.",
                reversedMeaning: "Domination, excessive control, rigidity. Tyranny or lack of discipline.",
                keywords: ["authority", "structure", "control", "father", "stability"],
                element: "Fire", astrologicalCorrespondence: "Aries"),

            TarotCard(id: 5, name: "The Hierophant", number: 5, arcana: .major, suit: nil,
                uprightMeaning: "Spiritual wisdom, tradition, conformity, institutions. Learning from established systems.",
                reversedMeaning: "Rebellion, subversiveness, challenging traditions. Breaking free from convention.",
                keywords: ["tradition", "conformity", "wisdom", "institutions", "belief"],
                element: "Earth", astrologicalCorrespondence: "Taurus"),

            TarotCard(id: 6, name: "The Lovers", number: 6, arcana: .major, suit: nil,
                uprightMeaning: "Love, harmony, relationships, values alignment, choices. Union of opposites.",
                reversedMeaning: "Self-love lacking, disharmony, imbalance. Values misalignment.",
                keywords: ["love", "union", "choice", "harmony", "relationships"],
                element: "Air", astrologicalCorrespondence: "Gemini"),

            TarotCard(id: 7, name: "The Chariot", number: 7, arcana: .major, suit: nil,
                uprightMeaning: "Control, willpower, success, action, determination. Victory through mastery.",
                reversedMeaning: "Lack of control, lack of direction, aggression. Power without focus.",
                keywords: ["willpower", "control", "victory", "determination", "action"],
                element: "Water", astrologicalCorrespondence: "Cancer"),

            TarotCard(id: 8, name: "Strength", number: 8, arcana: .major, suit: nil,
                uprightMeaning: "Courage, persuasion, influence, compassion. Gentle strength, not force.",
                reversedMeaning: "Inner weakness, self-doubt, low energy. Abuse of power.",
                keywords: ["courage", "patience", "compassion", "inner strength", "persuasion"],
                element: "Fire", astrologicalCorrespondence: "Leo"),

            TarotCard(id: 9, name: "The Hermit", number: 9, arcana: .major, suit: nil,
                uprightMeaning: "Soul searching, introspection, inner guidance, solitude. Wisdom through withdrawal.",
                reversedMeaning: "Isolation, loneliness, withdrawal from life. Lost in darkness.",
                keywords: ["solitude", "introspection", "wisdom", "guidance", "search"],
                element: "Earth", astrologicalCorrespondence: "Virgo"),

            TarotCard(id: 10, name: "Wheel of Fortune", number: 10, arcana: .major, suit: nil,
                uprightMeaning: "Change, cycles, fate, turning point. Life moves in cycles — adapt.",
                reversedMeaning: "Bad luck, resistance to change, breaking cycles. Fighting the inevitable.",
                keywords: ["cycles", "change", "fate", "luck", "turning point"],
                element: "Fire", astrologicalCorrespondence: "Jupiter"),

            TarotCard(id: 11, name: "Justice", number: 11, arcana: .major, suit: nil,
                uprightMeaning: "Justice, fairness, truth, cause and effect. Balance through truth.",
                reversedMeaning: "Unfairness, lack of accountability, dishonesty. Avoiding consequences.",
                keywords: ["justice", "fairness", "truth", "law", "balance"],
                element: "Air", astrologicalCorrespondence: "Libra"),

            TarotCard(id: 12, name: "The Hanged Man", number: 12, arcana: .major, suit: nil,
                uprightMeaning: "Pause, surrender, letting go, new perspectives. Wisdom through suspension.",
                reversedMeaning: "Delays, resistance, stalling. Refusing to release control.",
                keywords: ["surrender", "letting go", "pause", "sacrifice", "perspective"],
                element: "Water", astrologicalCorrespondence: "Neptune"),

            TarotCard(id: 13, name: "Death", number: 13, arcana: .major, suit: nil,
                uprightMeaning: "Endings, change, transformation, transition. Necessary death before rebirth.",
                reversedMeaning: "Resistance to change, inability to let go. Fear of endings.",
                keywords: ["endings", "transformation", "transition", "release", "rebirth"],
                element: "Water", astrologicalCorrespondence: "Scorpio"),

            TarotCard(id: 14, name: "Temperance", number: 14, arcana: .major, suit: nil,
                uprightMeaning: "Balance, moderation, patience, purpose. Finding the middle way.",
                reversedMeaning: "Imbalance, excess, lack of long-term vision. Extremes.",
                keywords: ["balance", "moderation", "patience", "harmony", "purpose"],
                element: "Fire", astrologicalCorrespondence: "Sagittarius"),

            TarotCard(id: 15, name: "The Devil", number: 15, arcana: .major, suit: nil,
                uprightMeaning: "Shadow self, attachment, addiction, restriction. Bondage to material or ego.",
                reversedMeaning: "Releasing limiting beliefs, detachment, freedom. Breaking chains.",
                keywords: ["bondage", "addiction", "materialism", "shadow", "restriction"],
                element: "Earth", astrologicalCorrespondence: "Capricorn"),

            TarotCard(id: 16, name: "The Tower", number: 16, arcana: .major, suit: nil,
                uprightMeaning: "Sudden change, upheaval, chaos, revelation. Destruction of false structures.",
                reversedMeaning: "Personal transformation, fear of change, averting disaster.",
                keywords: ["upheaval", "chaos", "revelation", "destruction", "awakening"],
                element: "Fire", astrologicalCorrespondence: "Mars"),

            TarotCard(id: 17, name: "The Star", number: 17, arcana: .major, suit: nil,
                uprightMeaning: "Hope, faith, purpose, renewal, spirituality. Light after darkness.",
                reversedMeaning: "Lack of faith, despair, disconnection. Lost hope.",
                keywords: ["hope", "faith", "inspiration", "renewal", "healing"],
                element: "Air", astrologicalCorrespondence: "Aquarius"),

            TarotCard(id: 18, name: "The Moon", number: 18, arcana: .major, suit: nil,
                uprightMeaning: "Illusion, fear, anxiety, subconscious, intuition. Navigate the darkness carefully.",
                reversedMeaning: "Clarity emerging, releasing fear, repressed emotion. Finding your way.",
                keywords: ["illusion", "intuition", "subconscious", "fear", "mystery"],
                element: "Water", astrologicalCorrespondence: "Pisces"),

            TarotCard(id: 19, name: "The Sun", number: 19, arcana: .major, suit: nil,
                uprightMeaning: "Success, radiance, abundance, vitality, joy. Pure positive energy.",
                reversedMeaning: "Inner child wounded, overly optimistic, delayed success.",
                keywords: ["success", "vitality", "joy", "confidence", "abundance"],
                element: "Fire", astrologicalCorrespondence: "Sun"),

            TarotCard(id: 20, name: "Judgement", number: 20, arcana: .major, suit: nil,
                uprightMeaning: "Reflection, reckoning, awakening, inner calling. Time to rise.",
                reversedMeaning: "Self-doubt, inner critic, ignoring the call. Harsh judgment.",
                keywords: ["judgment", "rebirth", "inner calling", "absolution", "reflection"],
                element: "Fire", astrologicalCorrespondence: "Pluto"),

            TarotCard(id: 21, name: "The World", number: 21, arcana: .major, suit: nil,
                uprightMeaning: "Completion, accomplishment, travel, fulfillment. The cycle is complete.",
                reversedMeaning: "Incomplete, lack of closure, seeking shortcuts. Almost there.",
                keywords: ["completion", "accomplishment", "travel", "fulfillment", "wholeness"],
                element: "Earth", astrologicalCorrespondence: "Saturn")
        ]
    }

    private var minorArcana: [TarotCard] {
        var cards: [TarotCard] = []
        var idCounter = 22

        // Wands (Fire)
        for i in 1...14 {
            let name = cardName(for: i, suit: .wands)
            cards.append(TarotCard(
                id: idCounter, name: name, number: i, arcana: .minor, suit: .wands,
                uprightMeaning: wandsUpright[i-1], reversedMeaning: wandsReversed[i-1],
                keywords: ["action", "energy", "passion", "creativity"],
                element: "Fire", astrologicalCorrespondence: nil))
            idCounter += 1
        }

        // Cups (Water)
        for i in 1...14 {
            let name = cardName(for: i, suit: .cups)
            cards.append(TarotCard(
                id: idCounter, name: name, number: i, arcana: .minor, suit: .cups,
                uprightMeaning: cupsUpright[i-1], reversedMeaning: cupsReversed[i-1],
                keywords: ["emotion", "relationships", "intuition", "love"],
                element: "Water", astrologicalCorrespondence: nil))
            idCounter += 1
        }

        // Swords (Air)
        for i in 1...14 {
            let name = cardName(for: i, suit: .swords)
            cards.append(TarotCard(
                id: idCounter, name: name, number: i, arcana: .minor, suit: .swords,
                uprightMeaning: swordsUpright[i-1], reversedMeaning: swordsReversed[i-1],
                keywords: ["thought", "conflict", "intellect", "communication"],
                element: "Air", astrologicalCorrespondence: nil))
            idCounter += 1
        }

        // Pentacles (Earth)
        for i in 1...14 {
            let name = cardName(for: i, suit: .pentacles)
            cards.append(TarotCard(
                id: idCounter, name: name, number: i, arcana: .minor, suit: .pentacles,
                uprightMeaning: pentaclesUpright[i-1], reversedMeaning: pentaclesReversed[i-1],
                keywords: ["material", "wealth", "career", "abundance"],
                element: "Earth", astrologicalCorrespondence: nil))
            idCounter += 1
        }

        return cards
    }

    private func cardName(for number: Int, suit: TarotSuit) -> String {
        switch number {
        case 1: return "Ace of \(suit.rawValue)"
        case 2...10: return "\(number) of \(suit.rawValue)"
        case 11: return "Page of \(suit.rawValue)"
        case 12: return "Knight of \(suit.rawValue)"
        case 13: return "Queen of \(suit.rawValue)"
        case 14: return "King of \(suit.rawValue)"
        default: return "\(number) of \(suit.rawValue)"
        }
    }

    // Abbreviated meanings for minor arcana
    private let wandsUpright = ["New creative spark", "Planning and decisions", "Expansion and foresight", "Celebration and harmony", "Competition and conflict", "Victory and recognition", "Defense and perseverance", "Swift action", "Resilience and courage", "Burden and responsibility", "Enthusiasm and exploration", "Energetic messenger", "Charismatic and confident", "Visionary leader"]
    private let wandsReversed = ["Delays", "Fear of unknown", "Obstacles", "Conflict", "Inner conflict", "Delayed success", "Giving up", "Hasty decisions", "Defensiveness", "Overwhelm", "Scattered energy", "Immaturity", "Arrogance", "Ruthlessness"]

    private let cupsUpright = ["New love", "Partnership", "Celebration", "Contemplation", "Loss and regret", "Nostalgia", "Choices and illusion", "Disappointment", "Wishes fulfilled", "Emotional fulfillment", "Creative dreamer", "Romantic messenger", "Compassionate intuitive", "Emotionally balanced leader"]
    private let cupsReversed = ["Emotional loss", "Imbalance", "Excess", "Apathy", "Moving on", "Living in past", "Clarity", "Withdrawal", "Unhappiness", "Dysfunction", "Immaturity", "Emotional manipulation", "Coldness", "Emotional volatility"]

    private let swordsUpright = ["Mental clarity", "Difficult choices", "Heartbreak", "Rest and recovery", "Defeat", "Transition", "Deception", "Restriction", "Anxiety", "Ruin and betrayal", "Curious mind", "Swift action", "Independent thinker", "Intellectual authority"]
    private let swordsReversed = ["Confusion", "Indecision", "Healing", "Restlessness", "Moving on", "Resistance", "Truth revealed", "Release", "Hope", "Recovery", "Scattered thoughts", "Impulsive", "Harsh", "Manipulative"]

    private let pentaclesUpright = ["New opportunity", "Juggling priorities", "Collaboration", "Greed", "Financial hardship", "Generosity", "Assessment", "Mastery", "Discipline", "Wealth", "Ambitious student", "Practical achiever", "Nurturing provider", "Abundant leader"]
    private let pentaclesReversed = ["Lost opportunity", "Disorganization", "Lack of teamwork", "Selfishness", "Recovery", "Strings attached", "Lack of progress", "Perfectionism", "Bad investments", "Financial loss", "Lack of commitment", "Laziness", "Jealousy", "Greed"]
}

struct TarotReading: Identifiable {
    let id = UUID()
    let card: TarotCard
    let isReversed: Bool
    let interpretation: String
}

struct ThreeCardSpread: Identifiable {
    let id = UUID()
    let past: TarotReading
    let present: TarotReading
    let future: TarotReading
    let question: String?
}
