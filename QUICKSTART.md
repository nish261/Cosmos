# Cosmic OS — Quick Start

## What You Have

A complete macOS menu bar app that:
- Calculates your astrological essence type
- Gives you daily cosmic guidance
- Tracks tasks with essence alignment
- Predicts energy and consequences
- Includes a focus timer
- Shows moon phases

---

## Get It Running (5 Minutes)

### Step 1: Open Xcode
```bash
open /Applications/Xcode.app
```

### Step 2: Create New Project
1. File → New → Project
2. Choose: macOS → App
3. Name: **CosmicOS**
4. Interface: SwiftUI
5. Language: Swift
6. Click Create

### Step 3: Add Source Files
1. In Finder, open: `cosmic-os/CosmicOS/Sources/`
2. Select all files and folders
3. Drag into Xcode sidebar (under CosmicOS folder)
4. Check "Copy items if needed"
5. Click Finish

### Step 4: Replace Info.plist
1. Delete the default Info.plist in Xcode
2. Drag `cosmic-os/CosmicOS/Info.plist` into Xcode
3. Make sure it's added to the target

### Step 5: Build & Run
Press **Cmd+R**

The app appears in your menu bar as ☉

---

## First Use

1. **Click the menu bar icon**
2. **Enter your birth details:**
   - Full name
   - Birth date
   - Exact birth time (as accurate as possible)
   - Birth city
3. **Click "Calculate My Chart"**
4. **Reveal your essence** — this is your cosmic operating system
5. **Start adding tasks** — see how they align with your essence
6. **Try the focus timer** — 25 or 50-minute sessions

---

## Features to Try

### Daily Oracle
Read your oracle message each morning. It's personalized to your essence type.

### Task Management
- Add your tasks for the day
- Click the crystal ball icon to see the **Task Oracle**
- It tells you what happens if you complete (or skip) your tasks
- Watch the essence alignment dots (5 dots = perfect alignment)

### Focus Timer
- Click "Start Focus"
- Choose 25 or 50 minutes
- The timer tracks your work and updates your energy

### Moon Phase
- Click the ☽ moon icon
- See current moon phase + guidance
- Each phase has different energy for action

### Energy Tracking
- Your energy depletes as you work
- Free time is **earned**, not stolen
- Formula: work time × essence alignment = free time

---

## Understanding Your Essence

You'll be one of 7 types:

- **☉ Sun** — The Creator-Leader
- **☽ Moon** — The Intuitive Nurturer
- **♂ Mars** — The Warrior-Doer
- **☿ Mercury** — The Connector-Thinker
- **♃ Jupiter** — The Optimist-Expander
- **♀ Venus** — The Artist-Lover
- **♄ Saturn** — The Builder-Master

Your essence is NOT a personality quiz result. It's derived from your birth chart (simplified for now — Phase 2 will use full astrological calculations).

Your essence describes:
- How you naturally operate
- Your strengths when "awake"
- Your traps when "asleep"
- How you win

---

## Tips for Daily Use

1. **Check it every morning** — read your oracle
2. **Plan your day with tasks** — see the forecast
3. **Use the focus timer** — it gamifies work without guilt
4. **Check moon phase** — align actions with lunar energy
5. **Don't ignore the trap warnings** — they're essence-specific and real

---

## What's Next

This is **Phase 1: MVP**. It works. It's useful. But it's just the beginning.

**Phase 2** adds:
- I Ching integration
- Tarot card system
- Real astrological calculations (Swiss Ephemeris)
- Planetary transits
- Vedic dasha periods

See `TODO.md` for full roadmap.

---

## Troubleshooting

**App doesn't appear in menu bar:**
- Check System Settings → Dock & Menu Bar for hidden icons
- Try Cmd+dragging menu bar icons to rearrange

**Onboarding stuck:**
- Make sure you filled all fields
- Birth time can be approximate if you don't know exactly

**Tasks not saving:**
- They're saved to UserDefaults
- To reset: `defaults delete com.yourname.cosmicos`

**Want to restart onboarding:**
```bash
defaults delete com.yourname.cosmicos.currentUser
```

---

## Questions?

Check:
- `README.md` — full technical overview
- `BUILD.md` — detailed build instructions
- `TODO.md` — what's coming next

---

**Now go use it. See if your essence type resonates. ⚡**
