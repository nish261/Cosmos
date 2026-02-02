import SwiftUI

struct IChingView: View {
    @State private var reading: HexagramReading? = nil
    @State private var isRevealing = false

    var body: some View {
        VStack(spacing: 20) {
            Text("I Ching Oracle")
                .font(.title2)
                .fontWeight(.bold)

            if let currentReading = reading {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        // Primary Hexagram
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Hexagram \(currentReading.primary.number)")
                                .font(.caption)
                                .foregroundColor(.secondary)

                            Text(currentReading.primary.name)
                                .font(.title3)
                                .fontWeight(.bold)

                            Text(currentReading.primary.chineseName)
                                .font(.subheadline)
                                .foregroundColor(.secondary)

                            Text("☰ \(currentReading.primary.trigrams.upper) over \(currentReading.primary.trigrams.lower) ☷")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(12)

                        // Judgment
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Judgment")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.secondary)
                            Text(currentReading.primary.judgment)
                                .font(.body)
                        }

                        // Interpretation
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Meaning")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.secondary)
                            Text(currentReading.interpretation)
                                .font(.body)
                        }

                        // Keywords
                        FlowLayout(spacing: 8) {
                            ForEach(currentReading.primary.keywords, id: \.self) { keyword in
                                Text(keyword)
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.purple.opacity(0.2))
                                    .cornerRadius(4)
                            }
                        }

                        // Transformed Hexagram
                        if let transformed = currentReading.transformed {
                            Divider()

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Changing to:")
                                    .font(.caption)
                                    .foregroundColor(.secondary)

                                Text("Hexagram \(transformed.number): \(transformed.name)")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)

                                Text(transformed.meaning)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.purple.opacity(0.1))
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                }
                .frame(maxHeight: 400)

                Button("Cast Another") {
                    reading = nil
                }
                .buttonStyle(.borderedProminent)

            } else {
                VStack(spacing: 16) {
                    Text("The I Ching speaks through 64 hexagrams.")
                        .multilineTextAlignment(.center)
                        .foregroundColor(.secondary)

                    Text("Cast the coins to receive guidance.")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Button("Cast Hexagram") {
                        castHexagram()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.purple)
                }
                .padding()
            }
        }
        .padding()
        .frame(width: 400)
    }

    private func castHexagram() {
        isRevealing = true
        // Simulate casting delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            reading = IChingService.shared.castHexagram()
            isRevealing = false
        }
    }
}

// Simple flow layout for keywords
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = FlowResult(in: proposal.replacingUnspecifiedDimensions().width, subviews: subviews, spacing: spacing)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = FlowResult(in: bounds.width, subviews: subviews, spacing: spacing)
        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.positions[index].x, y: bounds.minY + result.positions[index].y), proposal: .unspecified)
        }
    }

    struct FlowResult {
        var size: CGSize = .zero
        var positions: [CGPoint] = []

        init(in maxWidth: CGFloat, subviews: Subviews, spacing: CGFloat) {
            var currentX: CGFloat = 0
            var currentY: CGFloat = 0
            var lineHeight: CGFloat = 0

            for subview in subviews {
                let size = subview.sizeThatFits(.unspecified)

                if currentX + size.width > maxWidth && currentX > 0 {
                    currentX = 0
                    currentY += lineHeight + spacing
                    lineHeight = 0
                }

                positions.append(CGPoint(x: currentX, y: currentY))
                currentX += size.width + spacing
                lineHeight = max(lineHeight, size.height)
            }

            self.size = CGSize(width: maxWidth, height: currentY + lineHeight)
        }
    }
}
