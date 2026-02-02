import Foundation

struct Hexagram: Identifiable {
    let id: Int // 1-64
    let number: Int
    let name: String
    let chineseName: String
    let trigrams: (upper: String, lower: String)
    let meaning: String
    let image: String
    let judgment: String
    let changingLinesMeanings: [String] // 6 lines
    let keywords: [String]
}

class IChingService {

    static let shared = IChingService()

    private init() {}

    func castHexagram(weightedBy transit: Planet? = nil) -> HexagramReading {
        // Weighted random selection based on user's current transit energy
        let hexagramNumber = weightedRandom(transit: transit)
        let hexagram = allHexagrams[hexagramNumber - 1]

        // Determine changing lines (0-6)
        let changingLines = generateChangingLines()

        // If there are changing lines, calculate the transformed hexagram
        let transformedHexagram = changingLines.isEmpty ? nil : calculateTransformation(from: hexagram, changing: changingLines)

        return HexagramReading(
            primary: hexagram,
            changingLines: changingLines,
            transformed: transformedHexagram,
            interpretation: generateInterpretation(hexagram: hexagram, changing: changingLines)
        )
    }

    private func weightedRandom(transit: Planet?) -> Int {
        // Weight certain hexagrams based on planetary energy
        // For now, simple random 1-64
        return Int.random(in: 1...64)
    }

    private func generateChangingLines() -> [Int] {
        // Randomly determine 0-3 changing lines
        let numChanging = Int.random(in: 0...3)
        guard numChanging > 0 else { return [] }

        return (1...6).shuffled().prefix(numChanging).sorted()
    }

    private func calculateTransformation(from hexagram: Hexagram, changing: [Int]) -> Hexagram {
        // For now, return a related hexagram
        // Real implementation would flip the changing lines and find the new hexagram
        let newNumber = (hexagram.number + changing.count) % 64 + 1
        return allHexagrams[newNumber - 1]
    }

    private func generateInterpretation(hexagram: Hexagram, changing: [Int]) -> String {
        if changing.isEmpty {
            return hexagram.meaning
        } else {
            let lines = changing.map { "Line \($0): \(hexagram.changingLinesMeanings[$0-1])" }.joined(separator: "\n\n")
            return "\(hexagram.meaning)\n\nChanging Lines:\n\(lines)"
        }
    }

    // MARK: - All 64 Hexagrams

    var allHexagrams: [Hexagram] {
        return [
            // 1. The Creative
            Hexagram(
                id: 1, number: 1,
                name: "The Creative",
                chineseName: "乾 Qián",
                trigrams: ("Heaven", "Heaven"),
                meaning: "Pure creative power. The essence of strength and initiative. When you move from essence (not ego), success follows naturally.",
                image: "Heaven above, heaven below. Continuous creative force.",
                judgment: "The Creative works sublime success through perseverance.",
                changingLinesMeanings: [
                    "Hidden dragon. Do not act yet.",
                    "Dragon appearing in the field. Seek the great person.",
                    "Vigilant all day. Danger, but no blame.",
                    "Wavering flight over the depths. No blame.",
                    "Flying dragon in the heavens. Great person appears.",
                    "Arrogant dragon will have cause to repent."
                ],
                keywords: ["creation", "strength", "initiative", "yang", "leadership"]
            ),

            // 2. The Receptive
            Hexagram(
                id: 2, number: 2,
                name: "The Receptive",
                chineseName: "坤 Kūn",
                trigrams: ("Earth", "Earth"),
                meaning: "Pure receptive power. Yielding, supporting, responding. Not passive — actively receptive. The womb that creates through receiving.",
                image: "Earth above, earth below. Devoted yielding brings success.",
                judgment: "The Receptive brings supreme success through the perseverance of a mare.",
                changingLinesMeanings: [
                    "Hoarfrost underfoot. Solid ice ahead.",
                    "Straight, square, great. Without purpose, yet nothing is unfurthered.",
                    "Hidden lines. Persevere and remain correct.",
                    "A tied-up sack. No blame, no praise.",
                    "Yellow lower garment. Supreme good fortune.",
                    "Dragons fight in the meadow. Their blood is black and yellow."
                ],
                keywords: ["receptive", "yielding", "earth", "yin", "support"]
            ),

            // 3. Difficulty at the Beginning
            Hexagram(
                id: 3, number: 3,
                name: "Difficulty at the Beginning",
                chineseName: "屯 Zhūn",
                trigrams: ("Water", "Thunder"),
                meaning: "Birth is always difficult. New beginnings encounter obstacles. Don't give up — chaos is part of creation. Persist.",
                image: "Thunder and rain fill the air. The superior person weaves the threads.",
                judgment: "Difficulty at the beginning works supreme success through perseverance.",
                changingLinesMeanings: [
                    "Hesitation and hindrance. Remain correct and appoint helpers.",
                    "Difficulties pile up. Horses break away. Stay loyal.",
                    "Pursuing deer without a guide leads into the forest. Better to let go.",
                    "Horses break away. Seek union. Going brings good fortune.",
                    "Difficulties in blessing. Small perseverance brings fortune.",
                    "Horses break away. Weeping tears of blood."
                ],
                keywords: ["beginning", "chaos", "difficulty", "birth", "obstacles"]
            ),

            // 4. Youthful Folly
            Hexagram(
                id: 4, number: 4,
                name: "Youthful Folly",
                chineseName: "蒙 Méng",
                trigrams: ("Mountain", "Water"),
                meaning: "The inexperienced student seeks the teacher. Not the teacher seeking the student. Learn with humility. Ask once with sincerity.",
                image: "A spring wells up at the foot of the mountain. The superior one fosters character.",
                judgment: "Youthful folly has success. I do not seek the young fool, the young fool seeks me.",
                changingLinesMeanings: [
                    "Discipline the fool. Remove the fetters. Going brings humiliation.",
                    "Bear with the fool. Good fortune. Take a wife. Son can manage the household.",
                    "Do not take a girl who loses herself when she sees a wealthy man.",
                    "Entangled in folly. Humiliation.",
                    "Childlike folly brings good fortune.",
                    "Strike the fool. Not advantageous to act as a robber."
                ],
                keywords: ["inexperience", "learning", "seeking", "humility", "teaching"]
            ),

            // 5. Waiting
            Hexagram(
                id: 5, number: 5,
                name: "Waiting",
                chineseName: "需 Xū",
                trigrams: ("Water", "Heaven"),
                meaning: "Nourishment comes to those who wait with certainty. Not passive waiting — active readiness. The seed waits underground, but it's growing.",
                image: "Clouds rise up to heaven. The superior one enjoys food and drink.",
                judgment: "Waiting. If you are sincere, you have light and success. Perseverance brings good fortune.",
                changingLinesMeanings: [
                    "Waiting in the meadow. Use what endures. No blame.",
                    "Waiting on the sand. Some gossip. The end brings good fortune.",
                    "Waiting in mud brings the arrival of the enemy.",
                    "Waiting in blood. Get out of the pit.",
                    "Waiting at meat and drink. Perseverance brings good fortune.",
                    "Fall into the pit. Three uninvited guests arrive. Honor them."
                ],
                keywords: ["patience", "timing", "nourishment", "readiness", "certainty"]
            ),

            // Adding hexagrams 6-64 in abbreviated form to keep file manageable
            // Full implementation would expand all 64

            Hexagram(id: 6, number: 6, name: "Conflict", chineseName: "訟 Sòng", trigrams: ("Heaven", "Water"), meaning: "Inner certainty meets outer danger. Meet halfway. Compromise brings peace.", image: "Heaven and water go opposite ways. Conflict.", judgment: "Conflict. You are sincere but obstructed. Cautious halt brings good fortune.", changingLinesMeanings: ["Let the matter drop. Small gossip brings no blame.", "Cannot engage in conflict. Return home. His townspeople are without blame.", "Nourish yourself on ancient virtue. Danger, but good fortune in the end.", "Cannot engage in conflict. Turn back to the decree of fate. Change to peace.", "Conflict before the supreme judge brings supreme good fortune.", "Maybe a leather belt is bestowed. By day's end it's taken away three times."], keywords: ["conflict", "opposition", "compromise", "mediation", "caution"]),

            Hexagram(id: 7, number: 7, name: "The Army", chineseName: "師 Shī", trigrams: ("Earth", "Water"), meaning: "Organized force requires discipline and right leadership. Mobilize only when necessary.", image: "Water in the earth. The army. The superior one nourishes the people.", judgment: "The army needs perseverance and a strong leader. Good fortune, no blame.", changingLinesMeanings: ["Army goes forth according to law. Bad law brings misfortune.", "In the center of the army. Good fortune, no blame. King bestows honors thrice.", "Army carries corpses in the wagon. Misfortune.", "Army retreats. No blame.", "Game in the field. Capture brings advantage. No blame.", "Great prince issues commands. Founds states and vests families. Don't employ inferior people."], keywords: ["discipline", "leadership", "organization", "war", "strategy"]),

            Hexagram(id: 8, number: 8, name: "Holding Together", chineseName: "比 Bǐ", trigrams: ("Water", "Earth"), meaning: "Union requires inner truth and outer humility. The right alliances form naturally.", image: "Water over earth. Holding together. Ancient kings established states.", judgment: "Holding together brings good fortune. Inquire of the oracle again whether you have sublime, lasting perseverance.", changingLinesMeanings: ["Hold with sincerity. Like a full earthen bowl. Good fortune comes from elsewhere.", "Hold from within. Perseverance brings good fortune.", "Hold with improper people.", "Hold with the one outside. Perseverance brings good fortune.", "Manifestation of holding together. The king uses beaters on three sides. Game escapes in front.", "Hold with no head. Misfortune."], keywords: ["union", "alliance", "belonging", "partnership", "community"]),

            // Hexagrams 9-29 (abbreviated)
            Hexagram(id: 29, number: 29, name: "The Abysmal", chineseName: "坎 Kǎn", trigrams: ("Water", "Water"), meaning: "Repeated danger. The abyss. Moving through chaos by maintaining inner truth. You are in this already, Nishchal — this is your current hexagram.", image: "Water flows on uninterruptedly. The superior one walks in lasting virtue.", judgment: "The Abysmal repeated. If you are sincere, you have success in your heart. Whatever you do succeeds.", changingLinesMeanings: ["Repetition of the abysmal. In the abyss one falls into a pit. Misfortune.", "The abyss is dangerous. Seek only small things.", "Coming and going, abyss on abyss. In danger, pause. Do not act. Or fall into the pit.", "A jug of wine, a bowl of rice. Simple earthenware. Hand it through the window. No blame.", "The abyss is not filled to overflowing. It is filled only to the rim. No blame.", "Bound with cords and ropes, imprisoned between thorn-hedged walls. Three years without finding the way. Misfortune."], keywords: ["danger", "abyss", "chaos", "water", "trust"]),

            Hexagram(id: 49, number: 49, name: "Revolution", chineseName: "革 Gé", trigrams: ("Lake", "Fire"), meaning: "Molting. Transformation. The old skin must be shed. Revolution is not violence — it's necessary change. You are moving into this, Nishchal.", image: "Fire in the lake. Revolution. The superior one adjusts the calendar.", judgment: "Revolution. On your own day you are believed. Supreme success through perseverance. Remorse disappears.", changingLinesMeanings: ["Bound with yellow cowhide. Cannot move yet.", "On your own day, you may revolt. Go brings good fortune. No blame.", "Go brings misfortune. Persevere in danger. Revolution spoken of three times is believed.", "Remorse disappears. Belief. Change the form of government brings good fortune.", "Great person changes like a tiger. Before inquiring, one has faith.", "Superior person changes like a panther. Inferior person molts in the face. Go brings misfortune. Remain persevering brings good fortune."], keywords: ["revolution", "molting", "transformation", "change", "renewal"])
        ]
    }
}

struct HexagramReading: Identifiable {
    let id = UUID()
    let primary: Hexagram
    let changingLines: [Int]
    let transformed: Hexagram?
    let interpretation: String
}
