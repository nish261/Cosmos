# Cosmic OS - Complete Setup Instructions

**Follow these steps EXACTLY. Do not skip anything.**

---

## Step 1: Clone the Repository

```bash
cd ~/Desktop
git clone https://github.com/nish261/Cosmos.git
cd Cosmos
```

---

## Step 2: Open Xcode and Create New Project

1. **Open Xcode** (from Applications or Spotlight)

2. **File → New → Project**

3. **Choose template:**
   - Select **macOS** tab at the top
   - Select **App**
   - Click **Next**

4. **Configure project:**
   - Product Name: **CosmicOS**
   - Team: Select your Apple Developer account (or "None" for local testing)
   - Organization Identifier: **com.cosmicos** (or your domain)
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Storage: **None**
   - Use Core Data: **Unchecked**
   - Include Tests: **Unchecked**
   - Click **Next**

5. **Save location:**
   - Navigate to **~/Desktop/Cosmos**
   - **IMPORTANT:** Check "Create Git repository on my Mac" if asked
   - Click **Create**

---

## Step 3: Delete Default Files

In Xcode's left sidebar (Navigator), **DELETE these files:**
1. Right-click **CosmicOSApp.swift** → Delete → Move to Trash
2. Right-click **ContentView.swift** → Delete → Move to Trash
3. Right-click **Assets.xcassets** → Delete → Move to Trash (we'll use the one from repo)

---

## Step 4: Add Source Files from Repository

### Method A: Drag and Drop (Recommended)

1. In **Finder**, open: `~/Desktop/Cosmos/CosmicOS/Sources/`

2. Select **ALL folders and files** inside Sources:
   - CosmicOSApp.swift
   - Models/ folder
   - Views/ folder
   - Stores/ folder
   - Services/ folder

3. **Drag them** into Xcode's left sidebar, into the **CosmicOS** folder (blue icon)

4. **Important settings in the popup:**
   - ✅ **Check** "Copy items if needed"
   - ✅ **Check** "Create groups" (not folder references)
   - ✅ **Check** CosmicOS target
   - Click **Finish**

### Method B: Add Files (Alternative)

1. In Xcode: Right-click **CosmicOS** folder → **Add Files to "CosmicOS"...**
2. Navigate to `~/Desktop/Cosmos/CosmicOS/Sources/`
3. Select all folders
4. Same settings as above
5. Click **Add**

---

## Step 5: Replace Info.plist

1. In Xcode's left sidebar, find **Info.plist**

2. Right-click it → **Delete** → **Move to Trash**

3. In **Finder**, go to: `~/Desktop/Cosmos/CosmicOS/Info.plist`

4. **Drag** it into Xcode's **CosmicOS** folder

5. When popup appears:
   - ✅ Check "Copy items if needed"
   - ✅ Check CosmicOS target
   - Click **Finish**

---

## Step 6: Verify Project Structure

Your Xcode sidebar should now look like this:

```
CosmicOS/
├── CosmicOSApp.swift
├── Models/
│   ├── Oracle.swift
│   ├── Task.swift
│   └── User.swift
├── Views/
│   ├── MainView.swift
│   ├── OnboardingView.swift
│   └── Components/
│       ├── EnergySection.swift
│       ├── OracleCard.swift
│       └── TasksSection.swift
├── Stores/
│   └── UserStore.swift
├── Services/
│   └── AstrologyService.swift
└── Info.plist
```

**If anything is missing, go back to Step 4.**

---

## Step 7: Configure Build Settings

1. Click the **blue CosmicOS project icon** at the top of the sidebar

2. Select **CosmicOS** under TARGETS (not PROJECTS)

3. **General tab:**
   - Minimum Deployments: **macOS 13.0**
   - Identity → Display Name: **Cosmic OS**

4. **Signing & Capabilities tab:**
   - Team: Select your team (or leave as "None" for local testing)
   - If you get signing errors, check "Automatically manage signing"

---

## Step 8: Build and Run

1. At the top of Xcode, next to the Play/Stop buttons:
   - Click the device selector
   - Choose **My Mac (Mac Catalyst)** or **My Mac (Designed for iPad/iPhone)**
   - **NO** - select **My Mac** (not Mac Catalyst)

2. Press **Cmd + B** to build

3. **If you get errors:**
   - Copy the ENTIRE error message
   - Send it to Hermes
   - DO NOT continue until errors are fixed

4. **If build succeeds:**
   - Press **Cmd + R** to run
   - The app will launch
   - Look for the **☉** icon in your menu bar (top right of screen)
   - Click it to open the app

---

## Step 9: First Use

1. Click the menu bar icon (☉)

2. You'll see the onboarding screen

3. Enter:
   - Your full name
   - Birth date (click the calendar)
   - Birth time (as accurate as possible)
   - Birth place (city, country)

4. Click **"Calculate My Chart"**

5. Click **"Reveal My Essence"**

6. Wait 3 seconds for the loading animation

7. Your essence profile appears

---

## Troubleshooting

### "Build Failed" - General

1. Clean Build Folder: **Shift + Cmd + K**
2. Rebuild: **Cmd + B**
3. If still fails, send error to Hermes

### "No such module" errors

Make sure all files are:
- In the correct folders
- Added to the CosmicOS target (check file inspector on right)

### "Cannot find type 'X' in scope"

Files are missing. Go back to Step 4 and verify all files are added.

### App won't run / crashes immediately

1. Check Console app (Applications → Utilities → Console)
2. Filter for "CosmicOS"
3. Find the crash log
4. Send to Hermes

### Menu bar icon doesn't appear

1. Check System Settings → Dock & Menu Bar
2. Menu bar might be hidden (move cursor to top of screen)
3. Icon might be hidden by other icons (Cmd+drag to rearrange)

### App is stuck on onboarding

1. Make sure you filled ALL fields (name, date, time, location)
2. Click exactly on the buttons
3. If stuck, quit app (Cmd+Q) and restart

### Want to reset the app

```bash
defaults delete com.cosmicos.CosmicOS
```

Then restart the app.

---

## Next Steps After Successful Build

1. **Use it for 3-5 days** - Test all features
2. **Report bugs** - Tell Hermes what's broken
3. **Feedback** - Does your essence type resonate?

---

## Common Build Errors and Fixes

I'll add these as you encounter them. For now, if you get ANY error:

1. Copy the FULL error message
2. Take a screenshot if needed
3. Send to Hermes
4. I'll fix it immediately

---

**If you followed every step and it STILL doesn't work, send me:**
- Screenshot of Xcode sidebar (showing file structure)
- Screenshot of any error messages
- Output of: `xcodebuild -version`
