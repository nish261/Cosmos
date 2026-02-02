# Cosmic OS - Test Checklist

## Pre-Launch Tests

### Build & Run
- [ ] `swift build` completes without errors
- [ ] `swift run` launches app
- [ ] App icon appears in menu bar
- [ ] No dock icon (menu bar only mode)
- [ ] Click menu bar icon opens popover
- [ ] Click outside popover closes it

### Onboarding Flow
- [ ] First launch shows onboarding
- [ ] Can enter name
- [ ] Can select birth date
- [ ] Can select birth time
- [ ] Can enter birth location
- [ ] "Calculate My Chart" button disabled when fields empty
- [ ] "Calculate My Chart" button works when fields filled
- [ ] Shows "Mapping the Cosmos" screen
- [ ] "Reveal My Essence" button works
- [ ] Shows loading spinner
- [ ] After 3 seconds, shows dashboard
- [ ] Essence symbol appears in header
- [ ] Onboarding doesn't show on second launch

### Daily Oracle
- [ ] Oracle message displays
- [ ] Message is specific to essence type
- [ ] Energy forecast shown
- [ ] Guidance points (3) shown
- [ ] Oracle card has gold border

### Task Management
- [ ] Can add task by typing and pressing Enter
- [ ] Task appears in list with checkbox
- [ ] Shows time estimate (30m default)
- [ ] Shows 5-dot essence alignment indicator
- [ ] Can click checkbox to complete task
- [ ] Completed task gets strikethrough
- [ ] Completed task checkbox turns gold
- [ ] Right-click shows context menu
- [ ] "Delete" option in context menu works
- [ ] Task deleted from list

### Task Oracle
- [ ] Crystal ball icon appears when tasks exist
- [ ] Click crystal ball opens oracle modal
- [ ] Shows "If You Complete" section with 4+ items
- [ ] Shows "If You Skip" section with 2+ items
- [ ] Heavy load warning appears if >6 hours of tasks
- [ ] Can close modal

### Energy Tracking
- [ ] Energy bar displays (green when full)
- [ ] Shows percentage (100% initially)
- [ ] Free time shows "0.0 hrs" initially
- [ ] Energy updates after focus session
- [ ] Free time updates after completing tasks
- [ ] Low energy warning shows when <30%
- [ ] Bar color changes: green→yellow→orange→red

### Focus Timer
- [ ] "Start Focus" button opens timer modal
- [ ] Timer shows 25:00 initially
- [ ] Can select 25 or 50 minutes
- [ ] Changing duration updates timer
- [ ] Circular progress indicator visible
- [ ] Can click play button to start
- [ ] Timer counts down (25:00 → 24:59 → ...)
- [ ] Progress circle fills as time decreases
- [ ] Can pause timer
- [ ] Can reset timer
- [ ] Timer completes at 0:00
- [ ] Beep sound plays on completion
- [ ] Focus time logged to store
- [ ] Shows current task title (if any)

### Cosmic Tools - Moon
- [ ] Click ☽ button opens moon modal
- [ ] Shows moon phase name
- [ ] Shows illumination percentage
- [ ] Shows visual moon circle
- [ ] Shows action guidance
- [ ] Can close modal

### Cosmic Tools - I Ching
- [ ] Click ☯ button opens I Ching modal
- [ ] Shows "Cast Hexagram" button
- [ ] Click button shows loading briefly
- [ ] Shows hexagram number and name
- [ ] Shows Chinese name
- [ ] Shows trigrams (upper/lower)
- [ ] Shows judgment
- [ ] Shows meaning/interpretation
- [ ] Shows keywords
- [ ] If changing lines exist, shows transformation
- [ ] "Cast Another" button works

### Cosmic Tools - Tarot
- [ ] Click 🎴 button opens tarot modal
- [ ] Shows spread type picker (Single/Three Card)
- [ ] Can select spread type
- [ ] "Draw Card" button works for single
- [ ] Shows card name
- [ ] Shows upright or reversed
- [ ] Shows interpretation
- [ ] Shows keywords
- [ ] "Draw Another" button works
- [ ] "Draw Three Cards" works for 3-card spread
- [ ] Shows Past/Present/Future cards
- [ ] Each card shows name + interpretation

### Cosmic Tools - Planetary Hours
- [ ] Click ⏰ button opens hours modal
- [ ] Shows current planetary hour
- [ ] Shows planet symbol
- [ ] Shows time range
- [ ] Shows guidance
- [ ] Shows best activities (checkmarks)
- [ ] Shows avoid activities (X marks)
- [ ] "View All Hours Today" button works
- [ ] Shows 24 hours in list
- [ ] Current hour has "NOW" badge
- [ ] "Back to Current Hour" works

### Settings
- [ ] Click gear icon opens settings modal
- [ ] Shows app version
- [ ] Shows build date
- [ ] Shows task statistics (count, completed, focus time)
- [ ] "Reset" button shows confirmation alert
- [ ] Cancel button in alert works
- [ ] Reset button clears data and closes app
- [ ] After reset, app shows onboarding again
- [ ] GitHub link button opens browser

### Data Persistence
- [ ] Quit app (Cmd+Q on popover)
- [ ] Relaunch app
- [ ] User still logged in (no onboarding)
- [ ] Tasks from today still present
- [ ] Completed tasks still marked completed
- [ ] Focus time still logged
- [ ] Energy level restored

### Edge Cases
- [ ] Can add task with very long title (>50 chars)
- [ ] Can add 20+ tasks without UI breaking
- [ ] Completing all tasks shows 0 tasks in oracle
- [ ] Adding task with empty string does nothing
- [ ] Running timer while closing modal pauses timer
- [ ] Opening multiple tools simultaneously works
- [ ] Clicking outside modal closes it

### Visual/UX
- [ ] All text readable (no cutoff)
- [ ] Scrolling works in long content
- [ ] Buttons have hover states
- [ ] Colors match cosmic theme (dark background, gold accents)
- [ ] Icons load correctly
- [ ] No layout glitches
- [ ] Modal sizes appropriate (not too big/small)

### Performance
- [ ] App launches <2 seconds
- [ ] Popover opens instantly
- [ ] No lag when adding tasks
- [ ] Timer updates smoothly (no jitter)
- [ ] Modals open/close smoothly
- [ ] No memory leaks (can use for hours)

---

## Known Issues to Document
- [ ] Disk I/O errors in build log (harmless, cache issue)
- [ ] "Invalid Resource" warning (no resources folder, not needed)
- [ ] Energy doesn't persist across restarts (focus time resets)
- [ ] Moon phase calculation simplified (not astronomically accurate)
- [ ] Task essence alignment is random (not based on actual essence)
- [ ] Planetary hours use fixed 12-hour split (not actual sunrise/sunset)

---

## Pass/Fail Criteria

**Pass:** ≥90% of checklist items work as expected

**Issues:** Document any failures in GitHub issues

**Critical Failures (must fix):**
- App won't build
- App crashes on launch
- Can't complete onboarding
- Can't add/complete tasks
- Timer doesn't work

**Nice-to-fix (Phase 3):**
- Visual glitches
- Missing animations
- Unclear UX
- Performance issues

---

## Test Environment

- **macOS Version:** 13.0+ (Ventura or later)
- **Swift Version:** 5.9+
- **Build Tool:** Swift Package Manager
- **Test Method:** Manual testing

---

**Status:** Ready for comprehensive testing.
