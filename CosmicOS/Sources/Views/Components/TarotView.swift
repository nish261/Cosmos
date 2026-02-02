import SwiftUI

struct TarotView: View {
    @State private var singleReading: TarotReading?
    @State private var threeCardSpread: ThreeCardSpread?
    @State private var isRevealing = false
    @State private var spreadType: SpreadType = .single

    enum SpreadType {
        case single, threeCard
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Tarot Reading")
                .font(.title2)
                .fontWeight(.bold)

            // Spread type selector
            if singleReading == nil && threeCardSpread == nil {
                Picker("Spread Type", selection: $spreadType) {
                    Text("Single Card").tag(SpreadType.single)
                    Text("Three Card").tag(SpreadType.threeCard)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
            }

            if let reading = singleReading {
                // Single card reading
                SingleCardView(reading: reading)

                Button("Draw Another") {
                    singleReading = nil
                }
                .buttonStyle(.borderedProminent)
            } else if let spread = threeCardSpread {
                // Three card spread
                ThreeCardSpreadView(spread: spread)

                Button("Draw Another") {
                    threeCardSpread = nil
                }
                .buttonStyle(.borderedProminent)
            } else {
                VStack(spacing: 16) {
                    Text("The Tarot reveals what lies hidden.")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)

                    if spreadType == .single {
                        Text("Draw a single card for immediate guidance.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    } else {
                        Text("Past • Present • Future")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    Button(spreadType == .single ? "Draw Card" : "Draw Three Cards") {
                        drawCards()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.purple)
                }
                .padding()
            }
        }
        .padding()
        .frame(width: spreadType == .threeCard ? 600 : 400)
    }

    private func drawCards() {
        isRevealing = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            if spreadType == .single {
                singleReading = TarotService.shared.drawCard()
            } else {
                threeCardSpread = TarotService.shared.drawThreeCardSpread()
            }
            isRevealing = false
        }
    }
}

struct SingleCardView: View {
    let reading: TarotReading

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Card name
                VStack(alignment: .leading, spacing: 8) {
                    Text(reading.card.name)
                        .font(.title2)
                        .fontWeight(.bold)

                    if reading.isReversed {
                        Text("(Reversed)")
                            .font(.caption)
                            .foregroundColor(.red)
                    }

                    if let suit = reading.card.suit {
                        Text("\(suit.rawValue) • \(suit.element)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    if let astro = reading.card.astrologicalCorrespondence {
                        Text("⟡ \(astro)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(reading.isReversed ? Color.red.opacity(0.1) : Color.purple.opacity(0.1))
                .cornerRadius(12)

                // Interpretation
                VStack(alignment: .leading, spacing: 4) {
                    Text("Interpretation")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)
                    Text(reading.interpretation)
                        .font(.body)
                }

                // Keywords
                FlowLayout(spacing: 8) {
                    ForEach(reading.card.keywords, id: \.self) { keyword in
                        Text(keyword)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.purple.opacity(0.2))
                            .cornerRadius(4)
                    }
                }
            }
            .padding()
        }
        .frame(maxHeight: 400)
    }
}

struct ThreeCardSpreadView: View {
    let spread: ThreeCardSpread

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let question = spread.question {
                    Text("Question: \(question)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .italic()
                }

                HStack(spacing: 16) {
                    SpreadCardView(title: "Past", reading: spread.past)
                    SpreadCardView(title: "Present", reading: spread.present)
                    SpreadCardView(title: "Future", reading: spread.future)
                }
            }
            .padding()
        }
        .frame(maxHeight: 500)
    }
}

struct SpreadCardView: View {
    let title: String
    let reading: TarotReading

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.secondary)

            VStack(alignment: .leading, spacing: 4) {
                Text(reading.card.name)
                    .font(.headline)
                    .fontWeight(.bold)

                if reading.isReversed {
                    Text("(Reversed)")
                        .font(.caption2)
                        .foregroundColor(.red)
                }

                Text(reading.interpretation)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(4)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: 180)
            .background(reading.isReversed ? Color.red.opacity(0.1) : Color.purple.opacity(0.1))
            .cornerRadius(12)
        }
    }
}
