import Foundation

struct PlanetaryHour: Identifiable {
    let id = UUID()
    let planet: Planet
    let startTime: Date
    let endTime: Date
    let guidance: String
    let bestFor: [String]
    let avoidFor: [String]
}

class PlanetaryHoursService {
    static let shared = PlanetaryHoursService()

    private init() {}

    // Order of planetary hours (Chaldean order)
    private let planetaryOrder: [Planet] = [.saturn, .jupiter, .mars, .sun, .venus, .mercury, .moon]

    func currentPlanetaryHour(location: (lat: Double, lon: Double)? = nil) -> PlanetaryHour {
        let calendar = Calendar.current
        let now = Date()

        // For MVP, use simplified calculation (12-hour day/night split)
        // Real implementation would calculate actual sunrise/sunset for location
        let sunrise = calendar.date(bySettingHour: 6, minute: 0, second: 0, of: now)!
        let sunset = calendar.date(bySettingHour: 18, minute: 0, second: 0, of: now)!

        let isDaytime = now >= sunrise && now < sunset
        let periodStart = isDaytime ? sunrise : sunset
        let periodEnd = isDaytime ? sunset : calendar.date(byAdding: .hour, value: 12, to: sunset)!

        let hourDuration = periodEnd.timeIntervalSince(periodStart) / 12.0
        let hoursSincePeriodStart = now.timeIntervalSince(periodStart) / hourDuration
        let currentHourIndex = Int(hoursSincePeriodStart)

        let dayOfWeek = calendar.component(.weekday, from: now) // 1=Sunday, 2=Monday, etc
        let rulingPlanet = getRulingPlanet(for: dayOfWeek)
        let rulingIndex = planetaryOrder.firstIndex(of: rulingPlanet)!

        let planetIndex = (rulingIndex + currentHourIndex) % 7
        let planet = planetaryOrder[planetIndex]

        let hourStart = periodStart.addingTimeInterval(Double(currentHourIndex) * hourDuration)
        let hourEnd = hourStart.addingTimeInterval(hourDuration)

        return PlanetaryHour(
            planet: planet,
            startTime: hourStart,
            endTime: hourEnd,
            guidance: getGuidance(for: planet),
            bestFor: getBestActivities(for: planet),
            avoidFor: getAvoidActivities(for: planet)
        )
    }

    func todaysPlanetaryHours(location: (lat: Double, lon: Double)? = nil) -> [PlanetaryHour] {
        let calendar = Calendar.current
        let now = Date()
        let sunrise = calendar.date(bySettingHour: 6, minute: 0, second: 0, of: now)!
        let sunset = calendar.date(bySettingHour: 18, minute: 0, second: 0, of: now)!
        let nextSunrise = calendar.date(byAdding: .day, value: 1, to: sunrise)!

        var hours: [PlanetaryHour] = []

        // Calculate day hours (sunrise to sunset)
        let dayDuration = sunset.timeIntervalSince(sunrise) / 12.0
        // Calculate night hours (sunset to sunrise)
        let nightDuration = nextSunrise.timeIntervalSince(sunset) / 12.0

        let dayOfWeek = calendar.component(.weekday, from: now)
        let rulingPlanet = getRulingPlanet(for: dayOfWeek)
        let rulingIndex = planetaryOrder.firstIndex(of: rulingPlanet)!

        // Day hours
        for i in 0..<12 {
            let planetIndex = (rulingIndex + i) % 7
            let planet = planetaryOrder[planetIndex]
            let hourStart = sunrise.addingTimeInterval(Double(i) * dayDuration)
            let hourEnd = hourStart.addingTimeInterval(dayDuration)

            hours.append(PlanetaryHour(
                planet: planet,
                startTime: hourStart,
                endTime: hourEnd,
                guidance: getGuidance(for: planet),
                bestFor: getBestActivities(for: planet),
                avoidFor: getAvoidActivities(for: planet)
            ))
        }

        // Night hours
        for i in 0..<12 {
            let planetIndex = (rulingIndex + 12 + i) % 7
            let planet = planetaryOrder[planetIndex]
            let hourStart = sunset.addingTimeInterval(Double(i) * nightDuration)
            let hourEnd = hourStart.addingTimeInterval(nightDuration)

            hours.append(PlanetaryHour(
                planet: planet,
                startTime: hourStart,
                endTime: hourEnd,
                guidance: getGuidance(for: planet),
                bestFor: getBestActivities(for: planet),
                avoidFor: getAvoidActivities(for: planet)
            ))
        }

        return hours
    }

    private func getRulingPlanet(for weekday: Int) -> Planet {
        // 1=Sunday, 2=Monday, 3=Tuesday, 4=Wednesday, 5=Thursday, 6=Friday, 7=Saturday
        switch weekday {
        case 1: return .sun
        case 2: return .moon
        case 3: return .mars
        case 4: return .mercury
        case 5: return .jupiter
        case 6: return .venus
        case 7: return .saturn
        default: return .sun
        }
    }

    private func getGuidance(for planet: Planet) -> String {
        switch planet {
        case .sun:
            return "Hour of the Sun. Time for leadership, creativity, and bold action. Shine your light."
        case .moon:
            return "Hour of the Moon. Time for intuition, emotion, and receptivity. Feel deeply."
        case .mars:
            return "Hour of Mars. Time for action, courage, and competition. Move decisively."
        case .mercury:
            return "Hour of Mercury. Time for communication, learning, and connecting ideas. Think and speak."
        case .jupiter:
            return "Hour of Jupiter. Time for expansion, teaching, and optimism. Think big."
        case .venus:
            return "Hour of Venus. Time for beauty, love, and pleasure. Create harmony."
        case .saturn:
            return "Hour of Saturn. Time for structure, discipline, and long-term building. Work with patience."
        }
    }

    private func getBestActivities(for planet: Planet) -> [String] {
        switch planet {
        case .sun:
            return ["Leadership tasks", "Creative work", "Public speaking", "Starting new projects", "Visibility"]
        case .moon:
            return ["Emotional work", "Nurturing", "Intuitive practices", "Family time", "Rest"]
        case .mars:
            return ["Physical exercise", "Competitive work", "Difficult conversations", "Cutting through obstacles", "Bold action"]
        case .mercury:
            return ["Writing", "Communication", "Learning", "Networking", "Analysis"]
        case .jupiter:
            return ["Teaching", "Planning", "Legal matters", "Travel", "Expansion"]
        case .venus:
            return ["Art", "Romance", "Beauty", "Socializing", "Pleasure"]
        case .saturn:
            return ["Deep work", "Long-term planning", "Discipline", "Structure building", "Mastery practice"]
        }
    }

    private func getAvoidActivities(for planet: Planet) -> [String] {
        switch planet {
        case .sun:
            return ["Ego-driven decisions", "Seeking validation", "Over-extension"]
        case .moon:
            return ["Major decisions", "Suppressing emotions", "Harsh logic"]
        case .mars:
            return ["Patience-required tasks", "Collaboration", "Passive activities"]
        case .mercury:
            return ["Emotional decisions", "Physical labor", "Silence"]
        case .jupiter:
            return ["Detail work", "Pessimism", "Small thinking"]
        case .venus:
            return ["Conflict", "Hard labor", "Discipline"]
        case .saturn:
            return ["Risk-taking", "Fun", "Spontaneity"]
        }
    }
}
