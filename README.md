# ☉ Cosmic OS

A personal operating system aligned with your cosmic essence. macOS menu bar app integrating astrology, I Ching, Tarot, and planetary hours for intentional living.

**Status:** Phase 2 Complete - Fully Functional MVP ✅

---

## What It Does

Cosmic OS helps you:
- Understand your cosmic essence (Sun, Moon, Mars, Mercury, Jupiter, Venus, or Saturn type)
- Receive daily personalized oracle guidance
- Manage tasks aligned with your essence
- Track energy and earn free time through aligned work
- Access I Ching, Tarot, and Planetary Hours for guidance
- Use focus timer for deep work sessions

---

## Features

### 🌟 Core System
- **7 Essence Types** with unique strengths, traps, and guidance
- **Daily Oracle** personalized to your essence
- **Task Management** with essence alignment scoring
- **Energy Tracking** with visual bar (work depletes, completion earns)
- **Free Time System** - `work time × essence alignment = earned free time`
- **Focus Timer** - Pomodoro (25/50 min) with progress circle

### 🔮 Cosmic Tools
- **☽ Moon Phases** - 8 phases with action guidance
- **☯ I Ching** - 64 hexagrams with changing lines & transformations
- **🎴 Tarot** - Full 78-card deck, single + 3-card spreads, reversals
- **⏰ Planetary Hours** - Current hour + full day schedule

### ⚙️ App Features
- **Menu Bar App** - No dock icon, always accessible
- **Settings** - View stats, reset data
- **Data Persistence** - Everything saved locally
- **Dark Cosmic Theme** - Beautiful purple/gold UI

---

## Installation

### Requirements
- macOS 13.0+ (Ventura or later)
- Swift 5.9+ (pre-installed on macOS)

### Build from Source

```bash
# Clone the repo
git clone https://github.com/nish261/Cosmos.git
cd Cosmos

# Build
swift build

# Run
swift run
```

App will appear in your menu bar as a sun icon ☉

---

## Usage

### First Launch
1. Click sun icon in menu bar
2. Enter your birth details (name, date, time, location)
3. Click "Calculate My Chart"
4. Click "Reveal My Essence"
5. Explore your dashboard

### Daily Workflow
1. **Morning:** Read your daily oracle
2. **Plan:** Add tasks for the day
3. **Check Oracle:** Click crystal ball 🔮 to see forecasts
4. **Work:** Start focus timer, complete tasks
5. **Track:** Watch energy deplete and free time accumulate
6. **Evening:** Check stats and plan tomorrow

### Cosmic Guidance
- **☽ Moon** - Check lunar phase for timing guidance
- **☯ I Ching** - Cast hexagram for deeper wisdom
- **🎴 Tarot** - Draw cards for insight
- **⏰ Hours** - See which planetary hour favors what activities

---

## Documentation

- **[FEATURES.md](FEATURES.md)** - Complete feature list
- **[ARCHITECTURE.md](ARCHITECTURE.md)** - Technical architecture
- **[TODO.md](TODO.md)** - Roadmap & Phase 3 plans
- **[PHASE2_COMPLETE.md](PHASE2_COMPLETE.md)** - Phase 2 summary
- **[TEST_CHECKLIST.md](TEST_CHECKLIST.md)** - Testing guide

---

## Architecture

- **Language:** Swift 5.9+
- **Framework:** SwiftUI
- **State:** Combine (@Published, @ObservableObject)
- **Persistence:** UserDefaults
- **Menu Bar:** NSStatusBar + NSPopover
- **No Dependencies** (pure Swift)

**File Structure:**
```
CosmicOS/Sources/
├── Models/          # Data models (User, Task, Oracle, IChing, Tarot)
├── Views/           # SwiftUI views
│   └── Components/  # Reusable components
├── Stores/          # State management (UserStore, TaskStore, OracleStore)
└── Services/        # Business logic (AstrologyService, VedAstroService, etc.)
```

---

## Roadmap

### ✅ Phase 1 (Complete)
- Menu bar app
- Onboarding
- 7 essence types
- Task management
- Energy tracking
- Focus timer
- Moon phases

### ✅ Phase 2 (Complete)
- I Ching (64 hexagrams)
- Tarot (78 cards)
- Planetary Hours
- Settings panel
- Complete documentation

### 🚧 Phase 3 (Next)
- **Real Chart Calculations** via VedAstro API
- **AI Guidance** via Claude API
- **Historical Tracking** with Core Data
- **Expanded Views** (larger dashboard)
- **Export Features** (PDF reports)

---

## Known Limitations

This is an MVP with simplified calculations:
- Essence based on birth day only (not full chart)
- Moon phase approximated (not astronomically precise)
- Planetary hours use fixed 12-hour day/night
- Task essence alignment is randomized
- No historical data tracking

Phase 3 will add real Vedic/Western astrology calculations.

---

## Screenshots

*(Coming soon - run the app to see it in action!)*

---

## Contributing

Not currently accepting contributions (personal project in active development).

---

## License

Personal project - All rights reserved.

---

## Credits

**Built by:** Nishchal
**Built with:** Claude Code (Claude Sonnet 4.5)
**Date:** February 2026
**Version:** 1.0.0 (Phase 2)

**Astrological Data:** VedAstro API (vedastro.org)
**I Ching Translations:** Traditional interpretations
**Tarot Meanings:** Rider-Waite tradition

---

## Support

For bugs or feature requests, open an issue on [GitHub](https://github.com/nish261/Cosmos/issues).

---

**"We see clearly. We move through chaos. We transform completely. We stay grounded."**

☉ Cosmic OS - Your personal cosmic operating system.
