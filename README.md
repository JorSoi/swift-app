# SocialAlarm App

## Project Documentation

### Short Self-Introduction

Hey, this is Jorim! 👋🏼 I'm a 25-year-old Master's student currently in my third semester. I joined this course to learn more about what it's like to build a real product together with a team, as this is a great skill to have for the future! :)

### Problem Statement (max. 500 words)

As a student, it is often quite difficult to get up in the morning. Too much partying, too little sleep, or simply annoying deadlines keep you hiding under the covers. This is a challenging situation that often causes procrastination at the expense of one's own future. Since the German economy is collapsing and young people supposedly don't work hard enough anyway, there must be a change!

As a student myself, I know the secret key that drives every student out of bed in the morning: annoying alarms. The problem with these is that it is too easy to snooze and find yourself waking up to the next alarm an hour later. To prevent this, I need an application that puts severe social pressure on me so I never second-guess my alarms again.

### Requirements

#### Functional Requirements (User Stories)

* **As a user,** I want to view all the alarms I have already created. If I haven't created one yet, I want to see an empty screen with a small hint on where I can start creating one.
* **As a user,** I want to be able to configure my created alarms by either activating, deactivating, deleting, or creating them.
* **As a user,** I want to persist my alarms so that I don't have to recreate them on app reloads.
* **As a user,** I want active alarms to trigger at the specified time to wake up and either stop or snooze them.
* **As a user,** I want to notify all my persisted friends that I have pressed the snooze button whenever I snooze the alarm.
* **As a user,** I want to add friends so that the app sends a notification to each one once I snooze the alarm.
* **As a user,** I want to delete friends so that they don't receive notifications anymore when I snooze my alarm.
* **As a user,** I want to persist my friends so that I don't have to recreate them on app reload.

---

#### Quality Attributes & External Constraints

##### Human Interface Guidelines (HIG)

* Navigation uses `NavigationStack` with a tab bar (`TabView`) for the two main sections (Friends, Alarms) — see `ContentView.swift`.
* All icons are SF Symbols (`person.fill`, `alarm.fill`) to match iOS conventions.
* Using Apple's built-in `SheetView` for creating items while giving the user clear visual clues on the current form state (disabled "save" button) and error validation (e.g., duplicate email detected).
* Providing the user with empty-state views while offering multiple options to start adding either alarms or friends.

---

##### Dark Mode

The app fully supports dark mode to improve usability and user experience. All text and icon colors use Apple's built-in semantic system colors, ensuring that color contrasts and accessibility requirements are met in both light and dark mode.
The functionality of dark mode has been checked and verified by toggling the appearance settings. Users can simply toggle between light and dark mode by using their own screen settings as usual.

![Dark mode screenshot](screenshots/alarms-dark.png)
![Dark mode screenshot](screenshots/friends-dark.png)

---

##### Persistence

* Alarms are stored using SwiftData with a `@Model` class `Alarm` in `Models/Alarm.swift`.
* Friends are also stored using SwiftData with a `@Model` class `Friend` in `Models/Friend.swift`.
* The model container is injected at the app root in `SocialAlarmApp.swift`.
* Data survives app restarts — verified by adding an alarm, force-quitting, and relaunching.

---

##### Responsiveness

* Network requests to the Make Webhook Endpoint use `async/await` in `FriendViewModel.swift`.
* Since the requests are triggered as a side effect within `SnoozeAlarmIntent.swift`, they do not require progress or loading states to be shown to the user.

---

##### Error Handling

* Network errors are caught in `FriendViewModel.swift` within the respective functions and logged to the console via `Logger`.
* Incomplete forms are marked using the disabled modifier on the `save` button.
* Duplicate email errors are shown to the user while filling out the form via a section footer using a destructive color and a short informational hint.
* Missing app permissions will cause the user to see a warning on their screen prompting them to adjust their permission preferences in settings.

---

##### Logging 

* Using `os.Logger` as a global extension to reuse it across the entire application.
* **Logging information:** Info logs are used to highlight critical functional events such as alarm creations, friend creations, and related function executions.
* **Logging errors:** Error logs are used to highlight errors from try-catch blocks.

---

##### Responsible AI Usage

* **Xcode Coding Intelligence (Claude):** Used for code completion. Reviewed all suggestions before accepting — noted it occasionally hallucinated modifiers and parameters.
* **Google Gemini (Pro):** Used to follow SwiftUI's best practices, double-check `AlarmKit` implementation, and review code changes.

---

#### Glossary (Abbott's Analysis)

| Term | Definition |
| ---- | ---------- |
| User | The account that the application is associated with. Allows creation of alarms and friends. |
| Friend | Represents the person that the application will notify if a user decides to snooze their alarm. |
| Alarm | Represents one of the many alarms which a user can set up. Can be created and configured to trigger at any given time of the day. |

#### Analysis Object Model

![Analysis Object Model](diagrams/aom-diagram/aom.png)

---

### Architecture

#### Subsystem Decomposition

![Subsystem Decomposition](diagrams/component-diagram/subsystems.png)

* **Server Subsystem** - Handles data persistence through a database. It stores both alarms and users.
* **Client Subsystem** — Uses `AlarmsManager`, `FriendsManager`, and `NotificationsManager` components to trigger alarms and send notifications to all friends once an alarm is snoozed.

---
