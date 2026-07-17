# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.0.0] - 2025-07-17

### Added

#### Package Setup
- `lib/blocks_flutter.dart` — single import entry point for all blocks, theme, and widgets
- `pubspec.yaml` — package mode with `google_fonts` dependency

#### Design System (Theme)
- `AppColors` — full color token set for light and dark mode (background, foreground, card, primary, secondary, muted, border, destructive, success, warning, info)
- `AppTextStyles` — Inter-based typography scale (h1–h4, body, bodySmall, label, labelLarge, caption)
- `AppTheme` — `ThemeData` for light and dark mode with all component themes pre-applied

#### Base Widgets
- `BlocksButton` — primary, secondary, ghost, outline, destructive variants
- `BlocksInput` — text field with label, hint, error, prefix/suffix icons
- `BlocksCard` — container with border, radius, shadow
- `BlocksBadge` — status chip (default, secondary, outline, destructive, success, warning, info)
- `BlocksAvatar` — image or initials avatar with size options

#### Login & Signup (9 blocks)
- `Login01` — Email + Google
- `Login02` — Email, Password + Google
- `Login03` — Email + Password
- `Login04` — Social Buttons
- `Login05` — Card Signup Form
- `Login06` — Magic Link + SSO
- `Login07` — Full Page with Icons
- `Login08` — SSO
- `Login09` — Signup with Role Selection

#### Dialogs (12 blocks)
- `Dialog01` — Confirmation
- `Dialog02` — Warning Icon
- `Dialog03` — Input Field
- `Dialog04` — Two Buttons
- `Dialog05` — Password Confirmation
- `Dialog06` — Privacy Toggle
- `Dialog07` — Member List
- `Dialog08` — Link Share + Toggles
- `Dialog09` — Calendar + Time Picker
- `Dialog10` — Multi-Step Wizard
- `Dialog11` — Avatar Upload
- `Dialog12` — Notification Preferences

#### Stats (15 blocks)
- `Stats01` — Stats with Trending
- `Stats02` — Stats with Borders
- `Stats03` — Stats with Card Layout
- `Stats04` — Stats with Badges
- `Stats05` — Stats with Links
- `Stats06` — Stats with Status
- `Stats07` — Stats with Circular Progress
- `Stats08` — Stats Circular Progress + Links
- `Stats09` — Stats with Progress
- `Stats10` — Stats with Area Chart
- `Stats11` — Stats Dashboard + Progress Bars
- `Stats12` — Stats Usage Dashboard
- `Stats13` — Stats with Segmented Progress
- `Stats14` — Stats with Usage Breakdown
- `Stats15` — Stats with Value Breakdown

#### Onboarding (7 blocks)
- `Onboarding01` — Onboarding Flow
- `Onboarding02` — Workspace Setup
- `Onboarding03` — Steps with Progress
- `Onboarding04` — Accordion
- `Onboarding05` — Activity Feed
- `Onboarding06` — Timeline
- `Onboarding07` — Deploy Pipeline

#### Form Layout (5 blocks)
- `Form01` — Form with Workspace Fields
- `Form02` — Form with Side Labels
- `Form03` — Form with Checkbox Settings
- `Form04` — Form with Package Selection
- `Form05` — Form with Plan Selection

#### File Upload (6 blocks)
- `FileUpload01` — File Upload with Preview
- `FileUpload02` — File Upload Simple
- `FileUpload03` — Multi-File Dropzone
- `FileUpload04` — Drag & Drop
- `FileUpload05` — Upload with Progress
- `FileUpload06` — Upload with Status Sections

#### Tables (5 blocks)
- `Table01` — Table with Accordion
- `Table02` — Table with Actions
- `Table03` — Table with Filters
- `Table04` — Table with Grouped Rows
- `Table05` — Data Table

#### AI Chat (5 blocks)
- `Ai01` — AI Chat with Voice Input
- `Ai02` — AI Chat with Model Selection
- `Ai03` — AI Chat Compact Interface
- `Ai04` — AI Chat with File Attachments
- `Ai05` — AI Elements Chat

#### Sidebar (6 blocks)
- `Sidebar01` — Collapsible Sections
- `Sidebar02` — Dashboard Inset
- `Sidebar03` — Dashboard Floating
- `Sidebar04` — Double-Sided Mail
- `Sidebar05` — Double-Sided
- `Sidebar06` — Sidebar Replacement

#### Grid List (3 blocks)
- `GridList01` — Grid List with Dropdown context menu
- `GridList02` — Grid List with Links (hover-reveal external link)
- `GridList03` — Grid List with Icons (animated feature grid)

#### Command Menu (3 blocks)
- `CommandMenu01` — Command Menu with Groups
- `CommandMenu02` — Command Menu with Keyboard Shortcuts
- `CommandMenu03` — Command Menu with Docs Search

#### Example App
- Full showcase app in `example/` demonstrating all 76 blocks
- Home screen grid of 11 categories
- Category screen with block list
- Full-screen block preview
- Light/dark mode toggle

---

[1.0.0]: https://github.com/xxx/blocks_flutter/releases/tag/v1.0.0
