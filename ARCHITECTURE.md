# Cosmic OS — Architecture Overview

## High-Level Architecture

```
┌─────────────────────────────────────────┐
│          Menu Bar (NSStatusBar)         │
└─────────────────────────────────────────┘
                    │
                    ▼
┌─────────────────────────────────────────┐
│         NSPopover (Main Interface)       │
│                                          │
│  ┌────────────────────────────────────┐ │
│  │      MainView (SwiftUI Root)       │ │
│  └────────────────────────────────────┘ │
└─────────────────────────────────────────┘
                    │
        ┌───────────┴───────────┐
        ▼                       ▼
┌──────────────┐       ┌──────────────────┐
│ OnboardingView│       │  DashboardView   │
│ (First Run)   │       │  (Main UI)       │
└──────────────┘       └──────────────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        ▼                     ▼                     ▼
  ┌──────────┐         ┌──────────┐        ┌──────────────┐
  │ Oracle   │         │  Tasks   │        │   Energy     │
  │ Card     │         │ Section  │        │  & Timer     │
  └──────────┘         └──────────┘        └──────────────┘
```

---

## Project Structure

### Core App Layer
```
CosmicOSApp.swift
├── @main entry point
├── AppDelegate (NSApplicationDelegate)
│   ├── Creates NSStatusItem (menu bar icon)
│   └── Manages NSPopover (dropdown UI)
└── SwiftUI App lifecycle
```

**Key Responsibilities:**
- Initialize menu bar presence
- Handle popover show/hide
- Set up app-wide state

---

## Data Models

### User Model (`Models/User.swift`)
```swift
User
├── id: UUID
├── name: String
├── birthInfo: BirthInfo
│   ├── date, time, location
└── essence: EssenceProfile
    ├── primaryPlanet: Planet
    ├── archetype: String
    ├── description, strengths, traps
    └── howYouWin: String
```

**Purpose:** Represents the user's astrological identity and essence type.

**Computed:**
- Essence type from birth data (simplified in MVP)
- Full chart calculations (Phase 2)

---

### Task Model (`Models/Task.swift`)
```swift
CosmicTask
├── id, title, isCompleted
├── timeEstimate: Int (minutes)
├── category: TaskCategory
├── essenceAlignment: Double (0-1)
└── createdAt, completedAt

TaskOracle
├── Generates forecasts
│   ├── Energy forecast
│   ├── Essence score
│   ├── Cosmic weather
│   ├── Free time calculation
│   └── Skip consequences
└── Context-aware to user's essence
```

**Purpose:** Task management with cosmic context.

**Logic:**
- Essence alignment calculated based on task type
- Oracle generated dynamically based on pending tasks
- Warnings personalized to user's planetary type

---

### Oracle Model (`Models/Oracle.swift`)
```swift
DailyOracle
├── date: Date
├── message: String
├── energy: String
└── guidance: [String]

MoonPhase
├── phase: Phase (8 phases)
├── illumination: Double
├── nextPhaseDate: Date
└── actionGuidance: String
```

**Purpose:** Daily cosmic guidance and lunar tracking.

**Generation:**
- Oracle messages tailored to user's essence type
- Moon phase calculated (simplified; Phase 2 uses Ephemeris)

---

## State Management (Stores)

### UserStore (`Stores/UserStore.swift`)
```swift
@ObservableObject
class UserStore {
    @Published var currentUser: User?
    
    // Singleton
    static let shared = UserStore()
    
    // Persistence
    func saveUser(_ user: User)     // UserDefaults
    func loadUser()                  // On init
    func clearUser()                 // Reset
}
```

**Purpose:** Global user state, persisted across app launches.

---

### TaskStore (`Stores/UserStore.swift`)
```swift
@ObservableObject
class TaskStore {
    @Published var tasks: [CosmicTask]
    @Published var completedToday: Int
    @Published var focusTimeToday: Int
    
    func addTask(_ task: CosmicTask)
    func toggleTask(_ task: CosmicTask)
    func deleteTask(_ task: CosmicTask)
    func taskOracle(for user: User?) -> TaskOracle
}
```

**Purpose:** Task state and oracle generation.

**Persistence:** UserDefaults (filtered to today's tasks on load).

---

### OracleStore (`Stores/UserStore.swift`)
```swift
@ObservableObject
class OracleStore {
    @Published var todaysOracle: DailyOracle?
    
    func generateOracle()    // Based on UserStore.currentUser
}
```

**Purpose:** Daily oracle generation and state.

---

## Services Layer

### AstrologyService (`Services/AstrologyService.swift`)
```swift
class AstrologyService {
    func calculateEssence(from: BirthInfo) -> User
    
    // Phase 2:
    func calculateVedicChart(birthInfo: BirthInfo) -> VedicChart
    func calculateWesternChart(birthInfo: BirthInfo) -> WesternChart
    func currentTransits() -> [Transit]
}
```

**Purpose:** Astrological calculations.

**Current:** Simplified (essence based on birth day).

**Phase 2:** Swiss Ephemeris integration for real chart calculations.

---

## View Layer

### MainView (`Views/MainView.swift`)
```swift
MainView
├── UserStore check
│   ├── currentUser == nil → OnboardingView
│   └── currentUser exists → DashboardView
└── Provides environment objects to children

DashboardView
├── HeaderView (essence symbol + settings)
├── OracleCard (daily message)
├── CosmicToolsBar (Moon, I Ching, Tarot)
├── TasksSection (task list + oracle)
├── EnergySection (energy meter + free time)
└── FocusButtonBar (timer + expand)
```

**Purpose:** Root layout and navigation.

---

### OnboardingView (`Views/OnboardingView.swift`)
```swift
OnboardingView
├── Step 1: BirthDetailsView
│   ├── Input: name, date, time, location
│   └── Button: "Calculate My Chart"
├── Step 2: ProcessingView
│   └── Button: "Reveal My Essence"
└── Step 3: CalculatingChartView
    ├── Loading animation
    └── Calls AstrologyService
    └── Saves user to UserStore
```

**Purpose:** First-time user flow.

---

### Component Views (`Views/Components/`)

#### OracleCard.swift
- Displays daily oracle message
- Styled card with border + glow

#### CosmicToolsBar
- Buttons for Moon, I Ching, Tarot
- Opens modal sheets for each tool

#### MoonPhaseView
- Shows current moon phase
- Visual moon graphic (circle with illumination)
- Action guidance text

#### TasksSection.swift
- TaskRow for each task
  - Checkbox, title, time estimate
  - Essence alignment dots (5-dot scale)
- Add task input field
- Crystal ball icon → opens TaskOracleView

#### TaskOracleView
- Shows TaskOracle forecasts
- "If you complete" section (positive)
- "If you skip" section (warnings)

#### EnergySection.swift
- Energy meter (gradient bar)
- Free time earned display
- Low energy warning (if < 30%)

#### FocusTimerView
- Pomodoro timer (25/50 min options)
- Circular progress indicator
- Play/pause/reset controls
- Logs focus time to TaskStore

---

## Data Flow

### Onboarding Flow
```
User enters birth details
    ↓
BirthDetailsView → AstrologyService.calculateEssence()
    ↓
User object created
    ↓
UserStore.saveUser() → UserDefaults persistence
    ↓
MainView re-renders → DashboardView shown
```

### Task Management Flow
```
User adds task
    ↓
TaskStore.addTask() → Saves to UserDefaults
    ↓
TaskRow renders with essence alignment
    ↓
User clicks crystal ball
    ↓
TaskOracle.generate() → Uses tasks + user essence
    ↓
TaskOracleView displays forecasts
```

### Focus Session Flow
```
User clicks "Start Focus"
    ↓
FocusTimerView opens
    ↓
Timer counts down (1 sec intervals)
    ↓
On completion:
    ├── TaskStore.focusTimeToday += duration
    ├── NSSound.beep() (completion sound)
    └── Energy meter updates
```

### Energy Calculation
```
EnergySection.updateEnergy()
    ↓
totalMinutes = TaskStore.focusTimeToday
    ↓
energyDrain = totalMinutes / 480 (8 hours)
    ↓
energyLevel = 1.0 - energyDrain
    ↓
Gradient color based on level (green/yellow/red)
```

---

## Persistence Strategy

### Current (MVP)
- **UserDefaults** for all data
  - User profile
  - Tasks (today only)
  - Focus time

### Phase 2
- **Core Data** or **SwiftData** for:
  - Historical tasks
  - Focus session history
  - Chart calculations (cache)

---

## Extension Points (Phase 2+)

### Swiss Ephemeris Integration
```swift
// Add to AstrologyService
import SwissEphemeris

func calculateChart(birthInfo: BirthInfo) -> Chart {
    let julianDay = calculateJulianDay(from: birthInfo.date)
    let planets = SwissEph.planets(at: julianDay)
    // ...
}
```

### I Ching Integration
```swift
// New model: IChing.swift
struct Hexagram {
    let number: Int
    let name: String
    let lines: [Line]
    let meaning: String
}

// New view: IChingView.swift
// Weighted pull based on transits + natal chart
```

### Tarot Integration
```swift
// New model: Tarot.swift
struct TarotCard {
    let name: String
    let number: Int
    let suit: Suit?
    let meaning: String
    let image: String
}

// New view: TarotView.swift
// Weighted pull, deck style options
```

### Claude API Integration
```swift
// New service: AIService.swift
class AIService {
    func ask(question: String, context: UserContext) async -> String {
        // Call Claude API with chart + tasks + transits
    }
}
```

---

## Testing Strategy (Future)

### Unit Tests
- Models: essence calculation logic
- Stores: task operations, oracle generation
- Services: chart calculations (when real)

### UI Tests
- Onboarding flow (complete → user saved)
- Task management (add → complete → delete)
- Timer flow (start → pause → complete)

### Integration Tests
- Persistence (save → quit app → relaunch → load)
- Swiss Ephemeris accuracy (compare to known charts)

---

## Performance Considerations

### Current
- Minimal footprint (all in-memory + UserDefaults)
- No network calls
- Fast popover open (<100ms)

### Phase 2
- Cache chart calculations (expensive)
- Lazy load hexagram/tarot databases
- Background refresh for transits (App Refresh API)

### Phase 3
- Rate limit Claude API calls
- Background task queueing
- Memory optimization for large datasets (historical stats)

---

## Security & Privacy

### Current
- All data local (UserDefaults)
- No network calls
- No analytics

### Phase 2+
- Keychain for API keys (Claude, etc.)
- Optional iCloud sync (encrypted)
- Privacy policy (before App Store)

---

## Deployment

### Local Development
- Xcode → My Mac → Cmd+R

### Distribution
1. **Direct Download** (notarized .app)
2. **Mac App Store** (Phase 2+)
   - Requires App Store Connect setup
   - Sandbox compliance
   - App Review

### Code Signing
```bash
codesign --force --deep --sign "Developer ID" CosmicOS.app
```

### Notarization (for direct download)
```bash
xcrun notarytool submit CosmicOS.app --apple-id <email> --password <app-password>
```

---

## Key Design Decisions

### Why SwiftUI?
- Native, performant
- Declarative UI = less code
- Hot reload for fast iteration
- Future-proof (Apple's focus)

### Why Menu Bar App?
- Always accessible
- Doesn't demand attention
- Aligns with "cosmic OS" concept (background presence)

### Why UserDefaults (not Core Data)?
- Simpler for MVP
- No complex queries needed yet
- Easy migration path to Core Data later

### Why Simplified Calculations (MVP)?
- Ship fast, validate concept
- Swiss Ephemeris integration is non-trivial
- Can replace calculation logic without touching UI

---

## Next Steps for Development

1. **Test MVP thoroughly** (you)
2. **Gather feedback** (does essence resonate? is oracle useful?)
3. **Research Swiss Ephemeris Swift wrappers** (Phase 2 blocker)
4. **Design I Ching database structure** (64 hexagrams + lines)
5. **Source/commission Tarot imagery** (legal + aesthetic)

---

**This architecture is designed for rapid iteration. MVP is complete. Phase 2 adds depth without breaking what works.**
