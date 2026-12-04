# HabitTracker (iPhone)

A habit tracking app for iPhone, built with SwiftUI and SwiftData. Requires iOS 17 or later.

## Features
- Add habits with a name, emoji, colour and the weekdays they repeat on
- **Today** screen: tap to tick habits off, with a progress ring for the day
- Current streak, best streak, total check-ins and completion rate for each habit
- Monthly history calendar. Tap a past day to fix a missed tick.
- Repeating reminder notification for each habit
- Export all your data as JSON
- Everything is stored on the device; no account needed

## Files
```
HabitTracker/
  HabitTrackerApp.swift        App entry point and tab bar
  Models/Habit.swift           Habit model, plus streak and toggle helpers
  Models/Completion.swift      One record per day a habit was done
  Logic/Day.swift              Calendar-day type (no times, so no time-zone bugs)
  Logic/StreakCalculator.swift Streak and completion-rate rules (unit tested)
  Logic/NotificationManager.swift  Reminder scheduling
  Utilities/Color+Hex.swift    Colours and emoji choices
  Views/                       Today, row, detail, calendar, form and settings screens
HabitTrackerTests/
  StreakCalculatorTests.swift
```

## Set up in Xcode (about 5 minutes)
1. Open Xcode (16 or later), then choose **File → New → Project… → iOS → App**.
2. Fill in the options:
   - Product Name: **HabitTracker** (it must match exactly, because the tests import this module name)
   - Interface: **SwiftUI**, Language: **Swift**
   - Storage: **None** (this code sets up SwiftData itself)
   - Testing System: **XCTest** (or tick "Include Tests")
3. In the new project, **delete** `ContentView.swift` and `HabitTrackerApp.swift` (Move to Trash).
4. Drag everything inside this repo's `HabitTracker/HabitTracker/` folder (`HabitTrackerApp.swift`, `Models`, `Logic`, `Views`, `Utilities`) into the **HabitTracker** group in Xcode's sidebar. Choose **Copy items if needed** and make sure the **HabitTracker** target is ticked.
5. Drag `HabitTrackerTests/StreakCalculatorTests.swift` into the **HabitTrackerTests** group, with only the test target ticked. You can delete the placeholder test file Xcode made.
6. Select the **HabitTracker** project, then the app target. Under **General → Minimum Deployments**, set iOS to **17.0** or later.
7. Press **⌘U** to run the tests, then **⌘R** to run the app in the simulator.

## Run it on your iPhone
1. Plug in your iPhone and select it as the run destination at the top of Xcode.
2. Go to the target's **Signing & Capabilities** tab, tick **Automatically manage signing**, and pick your Apple ID as the Team. Add it under Xcode → Settings → Accounts if it isn't listed.
3. On the iPhone, turn on **Settings → Privacy & Security → Developer Mode** (the phone restarts).
4. Press **⌘R**. The first time, you may need to trust the developer in **Settings → General → VPN & Device Management**.

With a free Apple ID the app stops opening after 7 days. Run it from Xcode again to renew it. A paid Apple Developer account ($99 a year) removes that limit and lets you use TestFlight.

## Streak rules
- Days a habit isn't scheduled are skipped and don't break a streak.
- Ticking a habit on an unscheduled day still counts as a bonus.
- Today never breaks your streak. If you haven't ticked it yet, the streak shown runs to yesterday.
