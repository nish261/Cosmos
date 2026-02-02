# Cosmic OS Development TODO

## Phase 1: MVP ✅ (COMPLETE)
- [x] Menu bar app structure
- [x] Onboarding flow
- [x] Essence calculation (simplified)
- [x] Daily oracle
- [x] Task management
- [x] Task oracle
- [x] Energy tracking
- [x] Pomodoro timer
- [x] Moon phase display

---

## Phase 2: Cosmic Integration 🚧 (NEXT)

### High Priority
- [ ] **Swiss Ephemeris Integration**
  - Research Swift wrapper options
  - Install C library or use wrapper package
  - Implement real chart calculations
  - Replace simplified essence determination
  - Calculate exact moon phases
  - Planetary positions in real-time

- [ ] **I Ching System**
  - Create I Ching model (64 hexagrams)
  - Build hexagram database (meanings, changing lines)
  - Implement coin toss algorithm (or modern random)
  - Weight hexagram selection by transits + natal chart
  - Create hexagram display view
  - Link hexagrams to user tasks

- [ ] **Tarot System**
  - Source/license high-quality tarot images (or commission custom)
  - Create tarot card model (78 cards)
  - Build card meaning database
  - Implement card pull algorithm (weighted by transits)
  - Create card display view with reveal animation
  - Deck style options (Rider-Waite, Thoth, Modern)

- [ ] **Planetary Transits**
  - Calculate current planetary positions
  - Compare to natal chart
  - Identify active aspects (conjunction, trine, square, etc.)
  - Display transits view
  - Generate transit interpretations
  - Update oracle based on transits

### Medium Priority
- [ ] **Vedic Dasha Periods**
  - Calculate Mahadasha, Antardasha, Pratyantardasha
  - Display current dasha timeline
  - Generate period guidance
  - Show dasha shift dates

- [ ] **Planetary Hours**
  - Calculate planetary hours for each day
  - Show current planetary hour
  - Best time suggestions for tasks
  - Hourly guidance based on ruling planet

- [ ] **Nakshatra System**
  - Full 27 nakshatra database
  - Moon nakshatra display
  - Nakshatra characteristics
  - Transit through nakshatras

### Low Priority
- [ ] **Western Astrology Depth**
  - House system calculation (Placidus, Whole Sign, etc.)
  - Aspect patterns (Grand Trine, T-Square, etc.)
  - Retrograde tracking
  - Chart comparison (synastry)

---

## Phase 3: Intelligence 🔮 (FUTURE)

### AI Integration
- [ ] **Claude API Setup**
  - Integrate Anthropic Claude API
  - Secure API key storage
  - Rate limiting/cost management

- [ ] **AI Guidance Features**
  - "Ask for Guidance" interface
  - Context-aware responses (chart + tasks + transits)
  - Conversational oracle
  - Task prioritization suggestions
  - Pattern recognition across days

- [ ] **Smart Recommendations**
  - Best task order based on energy + transits
  - Break timing suggestions
  - Trap warnings (personalized to essence)
  - Weekly review insights

---

## Phase 4: Polish & Features 🎨 (FUTURE)

### Core Improvements
- [ ] **Settings Panel**
  - Notification preferences
  - Timer duration customization
  - Theme selection (dark variants)
  - Data export options
  - Reset/onboarding restart

- [ ] **Export Functionality**
  - Daily summary as PDF
  - Weekly report generation
  - Essence card as image (shareable)
  - Task history as CSV
  - Chart diagrams as PDF

- [ ] **Historical Tracking**
  - Calendar view of past days
  - Completion rate over time
  - Energy patterns chart
  - Essence alignment trends
  - Focus time statistics

- [ ] **Expanded View / Dashboard**
  - Larger window option (not just popover)
  - Multiple panels/tabs
  - Chart visualization
  - Deep dive into transits
  - Full I Ching library access

### UI/UX Polish
- [ ] **Visual Enhancements**
  - Custom app icon
  - Essence type illustrations
  - Animated transitions
  - Sound design (completion chimes, focus start)
  - Haptic feedback (on supported devices)

- [ ] **Accessibility**
  - VoiceOver support
  - Keyboard shortcuts
  - High contrast mode
  - Font size options

- [ ] **Performance**
  - Optimize chart calculations (cache)
  - Reduce memory footprint
  - Faster app launch
  - Background refresh optimization

---

## Phase 5: Expansion 🚀 (VISION)

### Platform Expansion
- [ ] **iOS Companion App**
  - iPhone version
  - iPad version with expanded views
  - Sync between Mac and iOS
  - iCloud data storage

- [ ] **Apple Watch**
  - Quick glance at energy level
  - Timer control
  - Daily oracle notification
  - Moon phase complication

- [ ] **Web Version** (Optional)
  - Browser-based dashboard
  - No installation required
  - Subscription model

### Community Features
- [ ] **Shared Essence Insights**
  - Anonymous essence type statistics
  - What works for similar types
  - Community oracle messages

- [ ] **Astrology Community** (Optional)
  - Connect with similar chart types
  - Share insights
  - Group challenges

---

## Technical Debt & Cleanup

### Code Quality
- [ ] Add unit tests (models, calculations)
- [ ] Add UI tests (critical flows)
- [ ] Code documentation (DocC comments)
- [ ] Refactor large views into smaller components
- [ ] Error handling improvements
- [ ] Logging system (for debugging user issues)

### Architecture
- [ ] Separate networking layer (for future API calls)
- [ ] Database layer (Core Data or SwiftData for history)
- [ ] Background task handling (App Refresh)
- [ ] Notification system (local notifications for reminders)

### Security
- [ ] Secure storage for API keys (Keychain)
- [ ] User data encryption
- [ ] Privacy policy
- [ ] App sandbox compliance

---

## Bugs & Known Issues

### Current Issues
- [ ] Energy calculation doesn't persist across app restarts
- [ ] Task oracle doesn't update real-time during task completion
- [ ] Moon phase calculation is simplified (not astronomically accurate)
- [ ] No error handling for missing birth data
- [ ] App icon is default (needs custom icon)

### Future Considerations
- [ ] What happens if user enters invalid birth location?
- [ ] How to handle time zones correctly?
- [ ] What if Swiss Ephemeris fails to load?
- [ ] Offline mode (cached transits)?

---

## Documentation Needed

### For Users
- [ ] User guide (how to use each feature)
- [ ] FAQ page
- [ ] Video tutorial (1-2 min)
- [ ] Essence type deep dive articles

### For Developers
- [ ] Architecture documentation
- [ ] API documentation (if we build one)
- [ ] Contributing guidelines (if open source)
- [ ] Build/deployment guide

---

## Marketing & Distribution

### Pre-Launch
- [ ] App icon design (commission or design)
- [ ] Website/landing page
- [ ] Demo video
- [ ] Screenshots for App Store

### Launch
- [ ] Submit to Mac App Store
- [ ] Product Hunt launch
- [ ] Twitter/social announcement
- [ ] Astrology communities (Reddit, Discord)

### Post-Launch
- [ ] Collect user feedback
- [ ] Iterate on UX pain points
- [ ] Build waitlist for iOS version

---

## Stretch Goals (Dream Features)

- [ ] Voice control ("Hey Cosmic OS, start focus session")
- [ ] AR chart visualization (iPhone with LiDAR)
- [ ] Integration with calendar apps (suggests tasks based on day's energy)
- [ ] Integration with productivity apps (Things, Notion, etc.)
- [ ] Slack/Discord bot version
- [ ] API for third-party integrations
- [ ] Custom essence quiz (beyond birth chart)
- [ ] Astro-weather widget (Home Screen, macOS Notification Center)
- [ ] Daily cosmic briefing email

---

## Notes

- **Priority:** Phase 2 (Cosmic Integration) is the big lift. Swiss Ephemeris + I Ching + Tarot.
- **Bottleneck:** Finding or building a good Swift wrapper for Swiss Ephemeris.
- **Quick Win:** I Ching can be done without Ephemeris (use simplified weighting).
- **User Feedback:** Launch Phase 1 MVP to a small group, gather feedback before Phase 2 investment.

---

**Current Status:** Phase 1 complete. Ready to test and deploy MVP. Phase 2 planning in progress.
