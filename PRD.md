# PRD: VoxLift — Voice-First Workout Logger

> Generated: 2026-03-19
> Template: ../app-factory/workflow/04-prd-creation.md

## Status: Draft

---

## 1. Executive Summary

**Product name**: VoxLift (placeholder until Step 08)

VoxLift is an opinionated, voice-first iOS workout logger. Users speak their workouts out loud — no tapping through exercise lists, no typing reps. Say "Today I work upper body, pushups and biceps" and the session is created. Say "I just did 50 reps of pushups" and the set is logged. Apple Intelligence + on-device speech recognition handle the understanding. SwiftData handles persistence.

The app is deliberately minimal. One input method (voice), one purpose (log workouts), zero friction.

**Target launch date**: April 2026

**Target platforms**: iOS 18+ (Apple Intelligence requires iOS 18)

**Business model**: TBD (Step 08). Likely free with Pro unlock for history/stats.

---

## 2. Problem Statement

### The Core Problem

Logging workouts during a session is annoying. Your hands are sweaty, you're between sets, and the last thing you want is to navigate a complex app UI to enter "3x12 bench press at 80kg." Most people either:
- Skip logging entirely (lose data)
- Use a notes app (unstructured, no stats)
- Use a workout app that requires too many taps (friction kills habit)

### Why Voice Solves This

Your mouth is free between sets. Your hands aren't. Voice input eliminates the friction that kills workout logging habits. One sentence replaces 5-10 taps.

---

## 3. Target Audience

### Primary Persona: Gym Regular

```
Name: Alex
Age: 25-40
Occupation: Any — goes to gym 3-5x/week
Tech savviness: Medium-High (iPhone user, comfortable with Siri)
Current solution: Apple Notes, Strong app, or memory
Frustration: Too many taps to log a set mid-workout
Willingness to pay: $4.99/month for something that actually sticks
Quote: "I want to track my progress but I always forget to log by the third exercise"
```

### Secondary Persona: Home Workout Person

```
Name: Sam
Age: 20-35
Occupation: Any — does bodyweight/dumbbell workouts at home
Tech savviness: Medium
Current solution: Nothing — just does the workout
Frustration: Has no record of what they did or progression over time
Willingness to pay: $2.99/month
Quote: "I know I should track but it's just pushups and stuff, apps feel overkill"
```

---

## 4. Goals & Success Metrics

| Goal | Metric | Target (Month 1) | Target (Month 6) |
|------|--------|-------------------|-------------------|
| Acquisition | Downloads | 500 | 5,000 |
| Activation | First voice-logged session | 70% | 80% |
| Retention | D7 retention | 25% | 35% |
| Engagement | Sessions logged/week (active users) | 2.5 | 3.5 |
| Revenue | MRR | $200 | $2,000 |

**Kill criteria**: D1 < 15% or D7 < 8% after 30 days with 500+ installs.

---

## 5. Feature Specification

### P0 — MVP (Launch)

#### Feature: Voice Session Creation
**Priority**: P0
**User story**: As a gym-goer, I want to say what I'm about to work on so that my session is set up instantly.
**Description**: User taps the mic button and says something like "Today I work upper body, it will be pushups and biceps curls." The app uses on-device speech recognition (`SFSpeechRecognizer`) to transcribe, then Apple Intelligence (`AppIntents` / on-device NLP) to extract:
- Muscle group (optional): "upper body", "legs", "back", etc.
- Exercise names: "pushups", "biceps curls"

The app creates a `WorkoutSession` with the corresponding `ExerciseLog` entries.

**Acceptance criteria**:
- [ ] Tap mic → speech recognition starts with visual feedback (waveform/pulse)
- [ ] Transcribed text is displayed in real-time
- [ ] App correctly extracts exercise names from natural speech
- [ ] A `WorkoutSession` is created with the current date/time
- [ ] One `ExerciseLog` is created per extracted exercise
- [ ] Muscle group tag is extracted if mentioned (optional field)
- [ ] User sees confirmation of what was created (session card with exercises listed)
- [ ] User can correct/edit before confirming (tap to rename, swipe to delete)
- [ ] Works offline (on-device speech recognition)
- [ ] Handles common exercise name variations ("pushups" = "push-ups" = "push ups")

**Technical notes**:
- `Speech` framework for transcription
- `AppIntents` framework for structured extraction via Apple Intelligence
- Fallback: simple keyword matching if Apple Intelligence is unavailable

---

#### Feature: Voice Set Logging
**Priority**: P0
**User story**: As a gym-goer mid-workout, I want to say what I just did so my set is logged without touching the screen.
**Description**: During an active session, user taps mic and says "I just did 50 reps of pushups" or "bench press 80 kilos 10 reps" or "3 sets of 12 squats at 60kg." The app extracts:
- Exercise name (must match an existing `ExerciseLog` in the session)
- Reps
- Weight (optional)
- Sets count (default 1)

A `SetLog` is created and attached to the matching `ExerciseLog`.

**Acceptance criteria**:
- [ ] Tap mic → speech recognition with visual feedback
- [ ] App extracts exercise name, reps, weight, and set count from speech
- [ ] Set is added to the correct `ExerciseLog` in the active session
- [ ] If exercise name doesn't match any existing log, app suggests closest match or offers to create new
- [ ] Supports formats: "50 reps of pushups", "bench press 80kg 10 reps", "3 sets of 12 squats"
- [ ] Weight unit respects user preference (kg/lbs) set in settings
- [ ] Confirmation shown with option to undo (swipe or tap)
- [ ] Running total updates immediately (e.g., "Pushups: 50 → 100 reps")
- [ ] Works offline

**Edge cases**:
- Ambiguous exercise name → show disambiguation picker
- No active session → prompt to create one first
- Exercise not in session → offer to add it

---

#### Feature: Active Session View
**Priority**: P0
**User story**: As a gym-goer, I want to see my current workout progress at a glance.
**Description**: The main screen during a workout. Shows the active session with all exercises and their logged sets.

**Acceptance criteria**:
- [ ] Displays session date, muscle group tag, and duration timer
- [ ] Lists all exercises in the session as expandable cards
- [ ] Each exercise card shows: name, total reps, total volume (reps × weight), and individual sets
- [ ] Sets displayed as compact chips (e.g., "12×80kg", "50 reps")
- [ ] Prominent mic button (FAB) always accessible for voice input
- [ ] "End Session" button to close the active session
- [ ] Supports pull-to-refresh (re-sort exercises by most recent activity)
- [ ] Empty exercise shows encouraging prompt ("Say your first set!")

**Design notes**:
- Mic button is the hero — large, centered at bottom, brand-colored
- Exercise cards use Layer 1 elevation
- Set chips are compact, scannable

---

#### Feature: Home Screen
**Priority**: P0
**User story**: As a user opening the app, I want to immediately see my current session or start a new one.
**Description**: The landing screen. Two states:
1. **Active session exists**: Shows the Active Session View
2. **No active session**: Shows a prompt to start one via voice, plus recent session history

**Acceptance criteria**:
- [ ] If active session → display Active Session View directly
- [ ] If no active session → show "Start a workout" CTA with mic button
- [ ] Recent sessions listed below (last 7 days)
- [ ] Each past session shows: date, muscle group, exercise count, total volume
- [ ] Tap past session → read-only detail view

---

#### Feature: Session History
**Priority**: P0
**User story**: As a user, I want to see my past workouts to track my progress.
**Description**: A scrollable list of all past sessions, grouped by week/month.

**Acceptance criteria**:
- [ ] Sessions grouped by week with section headers
- [ ] Each row shows: date, muscle group tag, exercise count, total sets, duration
- [ ] Tap to expand → full session detail with all exercises and sets
- [ ] Search by exercise name (e.g., search "bench press" → all sessions containing it)
- [ ] Filter by muscle group
- [ ] Empty state for new users with onboarding prompt

---

#### Feature: Data Models & Persistence
**Priority**: P0
**User story**: As a user, I want my workout data to persist across app launches.
**Description**: SwiftData models and persistence layer.

**Models**:

```swift
@Model WorkoutSession {
    var id: UUID
    var date: Date
    var muscleGroup: String?      // "upper body", "legs", etc.
    var endedAt: Date?             // nil = active session
    var exercises: [ExerciseLog]
}

@Model ExerciseLog {
    var id: UUID
    var name: String               // normalized: "pushups", "bench press"
    var order: Int                  // display order in session
    var session: WorkoutSession
    var sets: [SetLog]
}

@Model SetLog {
    var id: UUID
    var reps: Int
    var weight: Double?            // nil = bodyweight
    var weightUnit: WeightUnit     // .kg or .lbs
    var setNumber: Int             // 1, 2, 3...
    var completedAt: Date
    var exercise: ExerciseLog
}

enum WeightUnit: String, Codable {
    case kg, lbs
}
```

**Acceptance criteria**:
- [ ] Data persists across app launches
- [ ] Only one active session at a time (endedAt == nil)
- [ ] Deleting a session cascades to exercises and sets
- [ ] Deleting an exercise cascades to its sets

---

### P1 — Fast Follow (v1.1)

#### Feature: Exercise Autocomplete & Normalization
**Priority**: P1
**User story**: As a user, I want the app to recognize that "bench", "bench press", and "barbell bench press" are the same exercise.
**Description**: A local dictionary of common exercises with aliases. Voice input is matched against this dictionary to normalize names.
**Technical notes**: Local JSON dictionary, fuzzy string matching.

#### Feature: Progress Charts
**Priority**: P1
**User story**: As a user, I want to see my strength progression over time.
**Description**: Simple charts showing volume/max weight per exercise over time.
**Technical notes**: Swift Charts framework.

#### Feature: Apple Watch Companion
**Priority**: P1
**User story**: As a gym-goer, I want to log sets from my wrist without pulling out my phone.
**Description**: watchOS app with mic button for voice set logging. Syncs with phone via WatchConnectivity.

#### Feature: Siri Integration
**Priority**: P1
**User story**: As a user, I want to log sets via Siri without opening the app.
**Description**: App Intents exposed to Siri. "Hey Siri, log 12 reps of bench press at 80kg in VoxLift."

---

### P2 — Growth (v2.0)

#### Feature: Workout Templates
**Priority**: P2
**Description**: Save a session as a template ("Upper Body A") and start it with one voice command.

#### Feature: Rest Timer
**Priority**: P2
**Description**: Automatic rest timer between sets with haptic notification.

#### Feature: CloudKit Sync
**Priority**: P2
**Description**: Multi-device sync via CloudKit.

#### Feature: Social Sharing
**Priority**: P2
**Description**: Share workout summary as a styled card to Instagram Stories / Messages.

---

## 6. User Flows

### First-Time User Flow

```mermaid
graph TD
    A[App Launch] --> B{First time?}
    B -->|Yes| C[Onboarding: 3 screens]
    C --> C1[Screen 1: Voice-first concept + mic animation]
    C1 --> C2[Screen 2: How it works — speak, see, done]
    C2 --> C3[Screen 3: Mic permission request]
    C3 --> D[Speech permission prompt]
    D --> E[Home Screen — empty state]
    E --> F[CTA: Start your first workout]
    B -->|No| G{Active session?}
    G -->|Yes| H[Active Session View]
    G -->|No| I[Home — recent sessions + start CTA]
```

### Core Workout Loop

```mermaid
graph TD
    A[Home Screen] --> B[Tap mic: "Upper body, pushups and curls"]
    B --> C[Session created with 2 exercises]
    C --> D[Active Session View]
    D --> E[Tap mic: "50 reps of pushups"]
    E --> F[Set logged, card updates]
    F --> G{More sets?}
    G -->|Yes| D
    G -->|No| H[Tap End Session]
    H --> I[Session summary + celebration]
    I --> J[Home Screen — session in history]
```

---

## 7. Information Architecture

```
App
├── Onboarding (3 screens — voice concept, demo, mic permission)
├── Home / Active Session
│   ├── Start workout (mic CTA)
│   ├── Active session view
│   │   ├── Exercise cards with set chips
│   │   └── Voice input FAB
│   └── Recent sessions (last 7 days)
├── History
│   ├── All sessions (grouped by week)
│   ├── Session detail (read-only)
│   └── Search / filter
├── Settings
│   ├── Weight unit (kg/lbs)
│   ├── Microphone permissions
│   └── About / support
└── Widget (Home Screen)
    ├── Small: Last workout date + streak
    └── Medium: Today's session summary
```

## 7b. iOS Widget

- **Widget name**: VoxLift
- **Supported sizes**: Small (required), Medium (recommended)
- **Small**: Days since last workout + workout streak count
- **Medium**: Today's active/latest session — exercise names + total sets
- **Tap destination**: Home screen (active session if exists)
- **Update frequency**: Every 30 minutes (or on session end via WidgetKit reload)
- **Data source**: App Group shared SwiftData container
- **Design**: Same design system tokens as main app

---

## 8. Monetization Strategy

- **Free tier**: Unlimited voice logging, current session view, last 7 days history
- **Pro tier**: $3.99/month or $29.99/year
  - Full history
  - Progress charts (P1)
  - Export data (CSV)
  - Apple Watch companion (P1)
- **Trial**: 7-day free trial of Pro
- **Paywall placement**: Soft — shown when user tries to access history beyond 7 days or charts

---

## 9. Technical Architecture

- **Language**: Swift / SwiftUI
- **Min iOS version**: iOS 18+ (Apple Intelligence requirement)
- **Architecture**: MVVM with `@Observable`
- **Data persistence**: SwiftData (local-first)
- **Sync**: Local only for MVP. CloudKit in P2.
- **Auth**: None for MVP. Sign in with Apple in P2 (for sync).
- **Analytics**: TBD
- **Payments**: StoreKit 2
- **Key frameworks**:
  - `Speech` — on-device speech recognition
  - `AppIntents` — Apple Intelligence structured extraction
  - `SwiftData` — persistence
  - `WidgetKit` — home screen widget
  - `Charts` — progress visualization (P1)
  - `StoreKit` — subscriptions

### Voice Processing Pipeline

```
Mic Input
  → SFSpeechRecognizer (on-device, real-time transcription)
    → Raw text: "I just did 50 reps of pushups"
      → AppIntent / NLP Parser
        → Structured data: { action: "logSet", exercise: "pushups", reps: 50 }
          → SwiftData mutation
            → UI update
```

**Fallback strategy**: If Apple Intelligence structured extraction is unavailable (older devices, disabled), use regex-based keyword parsing:
- Pattern: `(\d+)\s*(reps?|sets?)\s*(of)?\s*(.+)`
- Pattern: `(.+)\s*(\d+)\s*(kg|lbs|kilos?|pounds?)?\s*(\d+)\s*reps?`

---

## 10. Legal & Compliance

- **Privacy Policy**: Required — app accesses microphone
- **Microphone usage**: On-device only, no audio stored or transmitted
- **Data**: All data local. No server. No tracking.
- **Privacy Nutrition Labels**: Microphone access (speech recognition). No data collected or shared.

---

## 11. App Store Strategy

- **Category**: Health & Fitness (primary), Productivity (secondary)
- **Keywords**: workout logger, voice workout, gym tracker, exercise log, voice fitness, rep counter, workout diary, gym log, set tracker, voice gym
- **Screenshots**: 5 key screens — onboarding, voice input, active session, history, widget
- **Pricing**: Free with IAP
- **Age rating**: 4+

---

## 12. Risks & Mitigations

| Risk | Probability | Impact | Mitigation |
|------|-------------|--------|-----------|
| Speech recognition accuracy for exercise names | Medium | High | Local exercise dictionary + fuzzy matching + manual correction UI |
| Apple Intelligence API limitations | Medium | High | Regex fallback parser that handles common patterns |
| Users uncomfortable speaking in gym | Medium | Medium | Position as "between sets" tool, whisper-friendly, future Watch companion |
| iOS 18 limits addressable market | Low | Medium | Acceptable — Apple Intelligence is the core differentiator |

---

## 13. Open Questions

1. **Apple Intelligence API**: What's the exact API surface for structured extraction from text in iOS 18? Need to prototype the `AppIntents` approach early.
2. **Exercise dictionary scope**: Ship with how many exercises? Start with top 100 gym exercises?

### Resolved

3. ~~Weight unit detection~~ → **Auto-detect from speech** ("80 kilos" → kg, "80 pounds" → lbs). Fall back to user setting if no unit spoken.
4. ~~Multiple sets shorthand~~ → **Yes, create N separate `SetLog` entries.** "3 sets of 12 at 80kg" → 3 `SetLog` records (setNumber 1, 2, 3) each with reps=12, weight=80, unit=kg.
5. ~~Session auto-end~~ → **Yes, auto-close after 3 hours of inactivity.** Show a "Session ended automatically" notice on next app open. User can reopen if needed.

---

## Deliverables

- [x] PRD.md complete with all sections
- [ ] Design System (Step 05)
- [ ] Feature Build (Step 06)
- [ ] UX Polish (Step 07)
- [ ] Branding (Step 08)
