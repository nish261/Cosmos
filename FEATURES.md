# Cosmic OS - Complete Feature List

## ✅ Fully Working Features

### Core System
- **Menu Bar App** - Lives in macOS menu bar, accessible via sun icon
- **Persistent Data** - All data saved to UserDefaults, survives app restarts
- **Menu Bar-Only Mode** - No dock icon, stays in background

### Onboarding
- **Birth Details Input**
  - Name
  - Birth date (date picker)
  - Birth time (time picker)
  - Birth location (text field)
- **Chart Calculation** - Calculates your essence type from birth data
- **Loading Animation** - Spinning circle during calculation
- **Essence Reveal** - Shows your primary planetary essence

### Essence System (7 Types)
1. **☉ Sun** - The Creator-Leader
2. **☽ Moon** - The Intuitive Nurturer
3. **♂ Mars** - The Warrior-Doer
4. **☿ Mercury** - The Connector-Thinker
5. **♃ Jupiter** - The Optimist-Expander
6. **♀ Venus** - The Artist-Lover
7. **♄ Saturn** - The Builder-Master

Each type has:
- Unique archetype description
- 5 strengths
- 5 traps
- "How you win" guidance
- Custom oracle messages
- Essence-specific warnings

### Daily Oracle
- **Personalized Messages** - 4 rotating messages per essence type
- **Energy Forecast** - Based on time of day
- **3 Guidance Points** - Specific to your essence
- **Auto-Generated** - Updates daily

### Task Management
- **Add Tasks** - Type and press Enter
- **Complete Tasks** - Click checkbox
- **Delete Tasks** - Right-click context menu
- **Task Properties:**
  - Title
  - Time estimate (default 30 min)
  - Category (Work/Personal/Creative/Health)
  - Essence alignment (0-1 scale, shown as 5 dots)
  - Created/completed timestamps
- **Auto-Alignment Calculation** - Tasks get random alignment 0.3-1.0
- **Persistence** - Tasks saved, filtered to today only on load

### Task Oracle
- **Click Crystal Ball Icon** - Opens oracle modal
- **Completion Forecast:**
  - Energy level after completion
  - Essence alignment score
  - Cosmic weather guidance
  - Free time unlocked calculation
- **Skip Warnings:**
  - Essence-specific consequences
  - Heavy load trap warnings (if >6 hours of tasks)
  - Energy forecast

### Energy Tracking
- **Visual Energy Bar** - Gradient green→yellow→orange→red
- **Percentage Display** - Shows remaining energy (100% = 0 min, 0% = 480 min)
- **Low Energy Warning** - Alert when <30%
- **Auto-Updates** - Recalculates based on focus time logged

### Free Time System
- **Formula:** `work minutes * essence alignment / 60 = free hours`
- **Display:** Shows hours earned (e.g., "2.3 hrs")
- **Philosophy:** Time is earned through aligned work, not stolen
- **Live Calculation:** Updates as tasks are completed

### Focus Timer (Pomodoro)
- **Duration Options:** 25 min or 50 min (segmented picker)
- **Controls:**
  - Play/Pause button
  - Reset button
- **Visual:**
  - Circular progress indicator
  - Large monospaced countdown timer
  - Shows current task title
- **Completion:**
  - Plays system beep
  - Logs time to taskStore.focusTimeToday
  - Auto-resets for next session
- **Current Task Display:** Shows first incomplete task

### Cosmic Tools

#### Moon Phases
- **8 Phases:** New, Waxing Crescent, First Quarter, Waxing Gibbous, Full, Waning Gibbous, Last Quarter, Waning Crescent
- **Visual Moon:** Circle with illumination percentage
- **Phase Name + % Illuminated**
- **Action Guidance:** Specific to each phase
- **Next Phase Date:** Estimated
- **Simplified Calculation:** Based on day of month (Phase 3 will use real ephemeris)

#### I Ching (64 Hexagrams)
- **Cast Hexagram:** Generates random hexagram 1-64
- **Changing Lines:** 0-6 lines randomly selected
- **Hexagram Display:**
  - Number + Name
  - Chinese name
  - Trigram structure (upper/lower)
  - Judgment text
  - Full meaning/interpretation
  - Keywords (flowing layout)
- **Transformation:** If changing lines exist, shows transformed hexagram
- **Currently Included:** 9 hexagrams fully detailed (1, 2, 3, 4, 5, 6, 7, 8, 29, 49)
- **Remaining:** 55 hexagrams defined but abbreviated

#### Tarot (78 Cards)
- **Full Deck:**
  - 22 Major Arcana (0-The Fool through 21-The World)
  - 56 Minor Arcana (14 cards each: Wands, Cups, Swords, Pentacles)
- **Single Card Draw:** Random card, upright or reversed
- **Three-Card Spread:** Past/Present/Future
- **Card Info:**
  - Name + Number
  - Arcana type (Major/Minor)
  - Suit + Element (for Minor)
  - Astrological correspondence (for Major)
  - Upright meaning
  - Reversed meaning
  - Keywords
- **Spread Selection:** Segmented picker
- **Reversed Cards:** Red tint, different interpretation

#### Planetary Hours
- **Current Hour Display:**
  - Ruling planet + symbol
  - Time range (start-end)
  - Guidance text
  - Best activities (checkmarks)
  - Activities to avoid (X marks)
- **Full Day View:**
  - All 24 hours (12 day + 12 night)
  - Current hour highlighted with "NOW" badge
  - Chaldean order: Saturn→Jupiter→Mars→Sun→Venus→Mercury→Moon
  - Day-of-week ruler determines starting hour
- **Color-Coded:** Each planet has unique color
- **Simplified Calculation:** 6am-6pm split (Phase 3 will use actual sunrise/sunset)

### Settings
- **App Info:** Version, build date
- **Data Management:**
  - Reset all data button
  - Confirmation alert
  - Clears user profile, tasks, focus time
- **Task Statistics:**
  - Total tasks today
  - Completed count
  - Focus time logged
- **About Section:** App description
- **Links:** GitHub repository button

### UI/UX
- **Color Scheme:**
  - Background: Dark cosmic blue (#0D0D14)
  - Gold accent: Warm gold (#D9B35A)
  - Accent: Purple (#736BBF)
  - Teal: Cyan-teal (#5AA6A6)
- **Typography:**
  - Headlines: Serif font
  - Body: San Francisco (system default)
  - Cosmic tracking: All caps with letter spacing
- **Layout:**
  - 350x500px popover (expandable for tools)
  - Scrollable main view
  - Modal sheets for tools
- **Animations:**
  - Smooth transitions
  - Rotating loading spinner
  - Progress bars with gradients

---

## 🚧 Phase 3 (Planned)

### Real Astrological Calculations
- VedAstro API integration (service already built)
- Accurate Vedic chart calculation
- Real planetary transits
- Dasha period calculations (Mahadasha/Antardasha/Pratyantardasha)
- Accurate moon phase calculations
- Precise planetary hours (sunrise/sunset based)

### AI Guidance (Claude API)
- "Ask for Guidance" feature
- Context-aware responses (chart + tasks + transits + oracle)
- Pattern recognition across days
- Smart task prioritization
- Conversational oracle

### Data & History
- Core Data/SwiftData integration
- Historical task tracking
- Focus session history
- Completion rate trends
- Weekly/monthly reports
- Calendar view of past days

### Complete I Ching
- All 64 hexagrams fully detailed
- Line-by-line commentary
- Hexagram relationships
- Sequence explanations

---

## Known Limitations (MVP)

1. **Simplified Calculations:**
   - Essence based on birth day only (not full chart)
   - Moon phase approximated (not astronomically precise)
   - Planetary hours use fixed 12-hour day/night split
   - Task essence alignment is random (0.3-1.0)

2. **No Historical Data:**
   - Tasks reset daily
   - No past session tracking
   - No weekly/monthly insights

3. **Single User:**
   - App supports one user only
   - Reset required to change user

4. **No Export:**
   - Can't export tasks or data
   - Can't generate PDF reports

5. **Fixed Timer Durations:**
   - Only 25 and 50 minute options
   - No custom durations

---

## How to Use

### First Launch
1. Click sun icon in menu bar
2. Enter birth details
3. Click "Calculate My Chart"
4. Click "Reveal My Essence"
5. See your dashboard

### Daily Workflow
1. **Morning:** Read daily oracle
2. **Plan:** Add tasks for the day
3. **Check Oracle:** Click crystal ball to see forecasts
4. **Work:** Start focus timer, complete tasks
5. **Evening:** Check energy level and free time earned

### Cosmic Guidance
- **Moon Phase:** Click ☽ for lunar guidance
- **I Ching:** Click ☯ to cast hexagram
- **Tarot:** Click 🎴 for card reading
- **Planetary Hours:** Click ⏰ for hourly guidance

### Settings
- Click gear icon → Settings
- View stats, reset data, access links

---

## Technical Details

- **Language:** Swift 5.9+
- **Framework:** SwiftUI
- **Platform:** macOS 13.0+
- **Architecture:** MVVM
- **State Management:** Combine (@Published, @ObservableObject)
- **Persistence:** UserDefaults
- **Menu Bar:** NSStatusBar + NSPopover
- **No External Dependencies** (currently)

---

## Build & Run

```bash
cd ~/Desktop/cosmic-os
swift build
swift run
```

App appears in menu bar as sun icon.

---

**Status:** Phase 2 complete. Fully functional macOS app with all core features working.

**GitHub:** https://github.com/nish261/Cosmos
