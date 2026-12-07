# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

- Build: `cd agenticai && xcodebuild build -project agenticai.xcodeproj -scheme TestingHub`
- Run: `cd agenticai && xcodebuild run -project agenticai.xcodeproj -scheme TestingHub`
- Test: `cd agenticai && xcodebuild test -project agenticai.xcodeproj -scheme TestingHub`
- Swift format: `cd agenticai && swift format`

## Architecture

This is a SwiftUI iOS app called "Testing Hub" designed for mobile-agent-testers demo and testing. The app has 5 screens that cover the 11 deliberate bugs documented in mobile-agent-testers BUGS.md.

### Screen Structure

- **ContentView** - Main entry point with buttons to navigate to each screen
- **SignUpView** - Tests bugs 1-4:
  - Bug 1: Email validation rejects `+`, capitals and sub-domains
  - Bug 2: Generic "Something went wrong" error message
  - Bug 3: 8-character password rule never shown before failing
  - Bug 4: Keyboard hides "Continue" on small iPhones (no keyboard avoidance)
- **HomeView** - Tests bugs 5-11:
  - Bug 5: Search is case-sensitive: "Apples" finds nothing
  - Bug 6: Empty tasks can be added
  - Bug 7: Header has fixed height: cut with large text sizes
  - Bug 8: "1 tasks" label detail-oriented personas
  - Bug 9: No empty state (blank screen when empty)
  - Bug 10: Task text hard-coded dark grey: unreadable in dark mode
  - Bug 11: Delete target is 12-pt "x", no confirmation, no undo
- **TaskDetailView** - Task detail navigation screen

### Key Components

- `ContentView` - Main UI with navigation between screens
- `SignUpView` - Email and password validation screen
- `HomeView` - Task list with search, empty state, dark mode issues
- `TaskDetailView` - Task detail view
- `MainFirebaseLogEventDelegate` - Firebase logging delegate
- `EServiceTechServiceContext` - Service order context structure

### mobile-agent-testers Integration

- App bundle identifier should be set for GitHub Actions workflow
- The 11 deliberate bugs from BUGS.md are intentionally embedded
- Run with: `gh workflow run agent-testers.yml -f source_repo=you/app -f app_id=com.testinghub.app`
- Reports write to `runs/<id>/SUMMARY.md`

### Development

- Open workspace: `open agenticai.xcodeproj`
- Scheme: `TestingHub` (updated from `agenticai`)
- SwiftUI views organized in `agenticai/` directory
- App entry point: `TestingHubApp` in `agenticaiApp.swift`
