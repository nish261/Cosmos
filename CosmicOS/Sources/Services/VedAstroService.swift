import Foundation

/// Integration with VedAstro API for accurate Vedic astrology calculations
/// API Docs: https://api.vedastro.org/swagger
class VedAstroService {
    static let shared = VedAstroService()

    private let baseURL = "https://api.vedastro.org"
    private init() {}

    // MARK: - Chart Calculation

    func calculateVedicChart(
        birthDate: Date,
        birthTime: Date,
        location: String,
        latitude: Double,
        longitude: Double
    ) async throws -> VedAstroChart {
        // Format birth time as required by VedAstro API
        let calendar = Calendar.current
        let dateComponents = calendar.dateComponents([.year, .month, .day], from: birthDate)
        let timeComponents = calendar.dateComponents([.hour, .minute], from: birthTime)

        guard let year = dateComponents.year,
              let month = dateComponents.month,
              let day = dateComponents.day,
              let hour = timeComponents.hour,
              let minute = timeComponents.minute else {
            throw VedAstroError.invalidDateFormat
        }

        // VedAstro API endpoint: /Calculate/PlanetData
        let urlString = "\(baseURL)/Calculate/PlanetData/Location/\(latitude)/\(longitude)/Time/\(formatTime(year: year, month: month, day: day, hour: hour, minute: minute))"

        guard let url = URL(string: urlString) else {
            throw VedAstroError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw VedAstroError.apiError
        }

        let chartData = try JSONDecoder().decode(VedAstroResponse.self, from: data)
        return parseChart(from: chartData)
    }

    // MARK: - Planetary Positions

    func getCurrentPlanetaryPositions() async throws -> [PlanetPosition] {
        // Get current planetary positions for transits
        let now = Date()
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month, .day, .hour, .minute], from: now)

        guard let year = components.year,
              let month = components.month,
              let day = components.day,
              let hour = components.hour,
              let minute = components.minute else {
            throw VedAstroError.invalidDateFormat
        }

        // Default location (can be updated based on user's actual location)
        let latitude = 0.0
        let longitude = 0.0

        let urlString = "\(baseURL)/Calculate/PlanetData/Location/\(latitude)/\(longitude)/Time/\(formatTime(year: year, month: month, day: day, hour: hour, minute: minute))"

        guard let url = URL(string: urlString) else {
            throw VedAstroError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw VedAstroError.apiError
        }

        let responseData = try JSONDecoder().decode(VedAstroResponse.self, from: data)
        return parsePlanetPositions(from: responseData)
    }

    // MARK: - Dasha Calculation

    func calculateDashaPeriods(birthInfo: BirthInfo) async throws -> [DashaPeriod] {
        // VedAstro API endpoint for Dasha calculations
        // Format: /Calculate/Dasha/...
        // Returns Mahadasha, Antardasha, Pratyantardasha periods

        // TODO: Implement when needed for Phase 3
        return []
    }

    // MARK: - Helpers

    private func formatTime(year: Int, month: Int, day: Int, hour: Int, minute: Int) -> String {
        // VedAstro expects format: DD/MM/YYYY/HH:MM/+00:00 (timezone offset)
        let timeZoneOffset = TimeZone.current.secondsFromGMT() / 3600
        let offsetString = String(format: "%+03d:00", timeZoneOffset)
        return "\(String(format: "%02d", day))/\(String(format: "%02d", month))/\(year)/\(String(format: "%02d", hour)):\(String(format: "%02d", minute))/\(offsetString)"
    }

    private func parseChart(from response: VedAstroResponse) -> VedAstroChart {
        // Parse the API response into our chart model
        // Extract planet positions, signs, nakshatras, etc.

        let planets: [VedAstroPlanet] = [] // Parse from response

        return VedAstroChart(
            ascendant: .aries, // Parse from response
            planets: planets,
            houses: [],
            nakshatras: []
        )
    }

    private func parsePlanetPositions(from response: VedAstroResponse) -> [PlanetPosition] {
        // Parse planet positions for transit calculations
        return []
    }
}

// MARK: - Models

struct VedAstroChart {
    let ascendant: ZodiacSign
    let planets: [VedAstroPlanet]
    let houses: [House]
    let nakshatras: [NakshatraPlacement]
}

struct VedAstroPlanet {
    let name: Planet
    let sign: ZodiacSign
    let degree: Double
    let nakshatra: String
    let pada: Int
    let house: Int
    let isRetrograde: Bool
}

struct House {
    let number: Int
    let sign: ZodiacSign
    let degree: Double
    let ruler: Planet
}

struct NakshatraPlacement {
    let planet: Planet
    let nakshatra: String
    let pada: Int
}

struct PlanetPosition {
    let planet: Planet
    let longitude: Double
    let latitude: Double
    let sign: ZodiacSign
    let degree: Double
}

struct DashaPeriod {
    let type: DashaType
    let planet: Planet
    let startDate: Date
    let endDate: Date
}

enum DashaType {
    case mahadasha
    case antardasha
    case pratyantardasha
}

// MARK: - API Response Models

struct VedAstroResponse: Codable {
    let status: String
    let payload: VedAstroPayload
}

struct VedAstroPayload: Codable {
    // Define based on actual API response structure
    // Will need to inspect actual API responses to complete this
}

// MARK: - Errors

enum VedAstroError: Error {
    case invalidDateFormat
    case invalidURL
    case apiError
    case parsingError

    var localizedDescription: String {
        switch self {
        case .invalidDateFormat:
            return "Invalid date format provided"
        case .invalidURL:
            return "Could not construct valid API URL"
        case .apiError:
            return "VedAstro API request failed"
        case .parsingError:
            return "Failed to parse API response"
        }
    }
}
