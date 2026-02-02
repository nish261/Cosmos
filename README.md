# Cosmic OS

A personal astrological operating system for macOS — menu bar app that combines Vedic astrology, Western astrology, I Ching, Tarot, and productivity tracking.

## Project Structure

```
CosmicOS/
├── Sources/
│   ├── CosmicOSApp.swift          # Main app entry point
│   ├── Models/
│   │   ├── User.swift              # User, BirthInfo, EssenceProfile, Planet enums
│   │   ├── Task.swift              # CosmicTask, TaskCategory, TaskOracle
│   │   └── Oracle.swift            # DailyOracle, MoonPhase
│   ├── Views/
│   │   ├── MainView.swift          # Main popover view and dashboard
│   │   ├── OnboardingView.swift    # Birth details input and chart calculation
│   │   └── Components/
│   │       ├── OracleCard.swift    # Daily oracle display
│   │       ├── TasksSection.swift  # Task management and oracle
│   │       └── EnergySection.swift # Energy tracking and focus timer
│   ├── Stores/
│   │   └── UserStore.swift         # State management for User, Tasks, Oracle
│   └── Services/
│       └── AstrologyService.swift  # Chart calculations (placeholder for Swiss Ephemeris)
├── Resources/
└── Info.plist
```

## Building the Project

### Requirements
- macOS 13.0+ (Ventura or later)
- Xcode 15.0+
- Swift 5.9+

### Setup

1. **Open in Xcode:**
   ```bash
   open cosmic-os/
   ```
   
   Then use Xcode's "Add Package" to create a new project, or:

2. **Create Xcode Project Manually:**
   - Open Xcode
   - File → New → Project
   - Choose "macOS → App"
   - Name: CosmicOS
   - Interface: SwiftUI
   - Language: Swift
   - Copy all files from `CosmicOS/Sources/` into your project

3. **Build and Run:**
   - Select "My Mac" as the target
   - Press Cmd+R to build and run
   - The app will appear in your menu bar as a ☉ icon

## Current Implementation Status

### ✅ Phase 1: MVP (Completed)
- [x] Menu bar app structure
- [x] Onboarding flow (birth details input)
- [x] Essence type calculation (simplified)
- [x] Essence profile display
- [x] Daily oracle generation
- [x] Task management
- [x] Task oracle (completion forecasts + consequences)
- [x] Energy tracking
- [x] Free time calculation
- [x] Pomodoro timer (25/50 min sessions)
- [x] Moon phase display

### 🚧 Phase 2: Cosmic Integration (Next)
- [ ] I Ching integration
- [ ] Tarot card integration
- [ ] Swiss Ephemeris integration for real chart calculations
- [ ] Planetary transits calculation
- [ ] Planetary hours
- [ ] Vedic dasha periods

### 📋 Phase 3: Intelligence (Future)
- [ ] Claude API integration for AI guidance
- [ ] Pattern recognition across tasks and energy
- [ ] Smart recommendations

### 🎨 Phase 4: Polish (Future)
- [ ] Export functionality (PDF/image)
- [ ] Historical stats and insights
- [ ] Settings panel
- [ ] Custom themes
- [ ] iOS companion app

## Key Features

### Essence Types
Seven planetary essence types with unique profiles:
- **Sun**: The Creator-Leader
- **Moon**: The Intuitive Nurturer
- **Mars**: The Warrior-Doer
- **Mercury**: The Connector-Thinker
- **Jupiter**: The Optimist-Expander
- **Venus**: The Artist-Lover
- **Saturn**: The Builder-Master

Each type has:
- Unique strengths and traps
- Personalized oracle messages
- Essence-aligned task recommendations

### Task Oracle
Provides forecasts for:
- Energy expenditure
- Essence alignment score
- Cosmic weather timing
- Free time unlocked
- Skip consequences with essence-specific warnings

### Energy System
- Dynamic energy tracking based on work time
- Energy depletes with focus sessions
- Resets daily
- Visual feedback (green → yellow → red)

### Free Time Unlocking
- Formula: `Work time × essence alignment = free time earned`
- Higher essence alignment = more free time
- Gamified productivity without guilt

## Technical Notes

### Simplified Calculations (MVP)
Current version uses simplified placeholder logic for:
- Essence type determination (based on birth day)
- Moon phase (based on day of month)
- Task essence alignment (randomized 0.3-1.0)

### Future: Real Ephemeris
Will integrate Swiss Ephemeris library for:
- Accurate Vedic (sidereal) calculations
- Accurate Western (tropical) calculations
- Real-time planetary transits
- Precise moon phases
- Dasha period calculations

## Development

### Adding New Essence Messages
Edit `Models/Oracle.swift` → `generateMessages(for:)`

### Adding New Task Categories
Edit `Models/Task.swift` → `TaskCategory` enum

### Customizing Timer Durations
Edit `Views/Components/EnergySection.swift` → `FocusTimerView` → `durations` array

## License

Proprietary — All rights reserved.

## Credits

Built for Nishchal Asri
Concept based on Gurdjieff's essence types + practical astrology
