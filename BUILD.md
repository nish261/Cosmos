# Building Cosmic OS

## Option 1: Xcode (Recommended)

### Step 1: Create New Xcode Project
1. Open Xcode
2. File → New → Project
3. Select "macOS" → "App"
4. Settings:
   - Product Name: **CosmicOS**
   - Team: Your Apple Developer account
   - Organization Identifier: com.yourname.cosmicos
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Storage: None
   - Create Git repository: Optional
5. Click "Create"

### Step 2: Copy Source Files
1. Delete the default files Xcode created (ContentView.swift, etc.)
2. Drag all files from `CosmicOS/Sources/` into your Xcode project
   - Make sure "Copy items if needed" is checked
   - Create groups (not folder references)
3. Replace Info.plist with the one from this repo

### Step 3: Configure Project
1. Select project in Navigator (blue icon at top)
2. General tab:
   - Deployment Target: macOS 13.0 or later
3. Signing & Capabilities tab:
   - Select your development team
   - Enable "Hardened Runtime" (if building for distribution)

### Step 4: Build and Run
1. Select "My Mac" as the run destination
2. Press **Cmd+R** or click the Play button
3. The app will launch and appear in your menu bar as ☉

### Step 5: Grant Permissions (if needed)
First run might ask for accessibility permissions — grant them.

---

## Option 2: Swift Package Manager (Advanced)

### Requirements
- Xcode Command Line Tools installed
- Swift 5.9+

### Build from Terminal
```bash
cd cosmic-os
swift build -c release
```

### Run
```bash
.build/release/CosmicOS
```

**Note:** SPM builds won't have menu bar integration out of the box. Xcode project is recommended.

---

## Option 3: Pre-built Binary (Coming Soon)
We'll provide a signed .app bundle you can download and run directly.

---

## Troubleshooting

### "Unable to load Info.plist"
- Make sure Info.plist is in your project and added to the target

### "LSUIElement key not working"
- Clean build folder (Shift+Cmd+K)
- Rebuild
- Quit app completely and relaunch

### "App crashes on launch"
- Check Console.app for crash logs
- Make sure all source files are added to the target
- Verify deployment target is macOS 13.0+

### "Menu bar icon doesn't appear"
- Check System Settings → Dock & Menu Bar
- Look for hidden icons (Cmd+drag to rearrange menu bar)

### "I can't see my tasks/oracle"
- First launch requires onboarding
- Enter your birth details
- If stuck, delete app data:
  ```bash
  defaults delete com.yourname.cosmicos
  ```

---

## Development Workflow

### Running in Debug Mode
- Xcode automatically runs in debug mode
- Console shows print statements
- Can set breakpoints

### Building for Release
```bash
# In Xcode
Product → Archive
```

Or via command line:
```bash
xcodebuild -scheme CosmicOS -configuration Release
```

### Hot Reload
SwiftUI supports hot reload in Xcode:
1. Edit any View file
2. Save (Cmd+S)
3. Canvas updates automatically (if enabled)

---

## Next Steps After Building

1. **Test Onboarding**
   - Enter your real birth details
   - Verify essence type calculation
   - Screenshot your essence card

2. **Test Task Management**
   - Add 3-5 tasks
   - Check task oracle predictions
   - Complete a task
   - Verify energy tracking

3. **Test Focus Timer**
   - Start a 25-minute session
   - Verify countdown works
   - Test pause/reset
   - Verify focus time logs

4. **Test Moon Phase**
   - Click moon icon
   - Verify current phase displays
   - Check action guidance

5. **Daily Usage**
   - Keep app running for a day
   - Use it naturally
   - Note any bugs or UX issues

---

## What Works Now (Phase 1 MVP)

✅ Menu bar app  
✅ Onboarding with birth details  
✅ Essence type calculation (simplified)  
✅ Daily oracle generation  
✅ Task list with essence alignment  
✅ Task oracle (forecasts + consequences)  
✅ Energy tracking  
✅ Free time calculation  
✅ Pomodoro timer (25/50 min)  
✅ Moon phase display  

## What's Coming (Phase 2)

⏳ I Ching integration  
⏳ Tarot card system  
⏳ Swiss Ephemeris (real chart calculations)  
⏳ Planetary transits  
⏳ Vedic dasha periods  
⏳ Planetary hours  

## What's Future (Phase 3+)

🔮 Claude API integration  
🔮 Pattern recognition  
🔮 Smart recommendations  
🔮 Export functionality  
🔮 Historical stats  
🔮 iOS companion app  

---

**Ready to build? Follow Option 1 (Xcode) above. ⚡**
