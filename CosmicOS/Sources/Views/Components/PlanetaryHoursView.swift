import SwiftUI

struct PlanetaryHoursView: View {
    @State private var currentHour: PlanetaryHour
    @State private var allHours: [PlanetaryHour] = []
    @State private var showAllHours = false

    init() {
        let hour = PlanetaryHoursService.shared.currentPlanetaryHour()
        _currentHour = State(initialValue: hour)
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Planetary Hours")
                .font(.title2)
                .fontWeight(.bold)

            if !showAllHours {
                // Current hour view
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        // Header
                        HStack {
                            Text(currentHour.planet.symbol)
                                .font(.system(size: 40))

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Hour of \(currentHour.planet.rawValue)")
                                    .font(.title3)
                                    .fontWeight(.bold)

                                Text(timeRangeString(from: currentHour.startTime, to: currentHour.endTime))
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(planetColor(currentHour.planet).opacity(0.2))
                        .cornerRadius(12)

                        // Guidance
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Guidance")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.secondary)

                            Text(currentHour.guidance)
                                .font(.body)
                        }

                        // Best for
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Best Activities")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.secondary)

                            ForEach(currentHour.bestFor, id: \.self) { activity in
                                HStack(spacing: 8) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                        .font(.caption)
                                    Text(activity)
                                        .font(.caption)
                                }
                            }
                        }

                        // Avoid
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Avoid")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.secondary)

                            ForEach(currentHour.avoidFor, id: \.self) { activity in
                                HStack(spacing: 8) {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(.red)
                                        .font(.caption)
                                    Text(activity)
                                        .font(.caption)
                                }
                            }
                        }
                    }
                    .padding()
                }
                .frame(maxHeight: 400)

                Button("View All Hours Today") {
                    allHours = PlanetaryHoursService.shared.todaysPlanetaryHours()
                    showAllHours = true
                }
                .buttonStyle(.borderedProminent)

            } else {
                // All hours view
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(allHours) { hour in
                            HourRowView(hour: hour, isCurrent: isCurrent(hour))
                        }
                    }
                    .padding()
                }
                .frame(maxHeight: 400)

                Button("Back to Current Hour") {
                    showAllHours = false
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
        .frame(width: 400)
        .onAppear {
            // Update current hour
            currentHour = PlanetaryHoursService.shared.currentPlanetaryHour()
        }
    }

    private func isCurrent(_ hour: PlanetaryHour) -> Bool {
        let now = Date()
        return now >= hour.startTime && now < hour.endTime
    }

    private func timeRangeString(from start: Date, to end: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return "\(formatter.string(from: start)) - \(formatter.string(from: end))"
    }

    private func planetColor(_ planet: Planet) -> Color {
        switch planet {
        case .sun: return .yellow
        case .moon: return .gray
        case .mars: return .red
        case .mercury: return .teal
        case .jupiter: return .purple
        case .venus: return .pink
        case .saturn: return .blue
        }
    }
}

struct HourRowView: View {
    let hour: PlanetaryHour
    let isCurrent: Bool

    var body: some View {
        HStack(spacing: 12) {
            Text(hour.planet.symbol)
                .font(.title3)

            VStack(alignment: .leading, spacing: 2) {
                Text(hour.planet.rawValue)
                    .font(.subheadline)
                    .fontWeight(isCurrent ? .bold : .regular)

                Text(timeRangeString(from: hour.startTime, to: hour.endTime))
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }

            Spacer()

            if isCurrent {
                Text("NOW")
                    .font(.caption2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.green)
                    .cornerRadius(4)
            }
        }
        .padding()
        .background(isCurrent ? planetColor(hour.planet).opacity(0.2) : Color.gray.opacity(0.05))
        .cornerRadius(8)
    }

    private func timeRangeString(from start: Date, to end: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return "\(formatter.string(from: start)) - \(formatter.string(from: end))"
    }

    private func planetColor(_ planet: Planet) -> Color {
        switch planet {
        case .sun: return .yellow
        case .moon: return .gray
        case .mars: return .red
        case .mercury: return .teal
        case .jupiter: return .purple
        case .venus: return .pink
        case .saturn: return .blue
        }
    }
}
