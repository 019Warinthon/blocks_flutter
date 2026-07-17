# blocks_flutter

> Beautiful Flutter UI blocks — ready to use. Inspired by [blocks.so](https://blocks.so).

[![pub.dev](https://img.shields.io/pub/v/blocks_flutter.svg)](https://pub.dev/packages/blocks_flutter)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

A Flutter package with **76 production-ready UI blocks** across 11 categories. Import once, use everywhere — no copy-pasting required.

---

## ✨ Features

- 🎨 **Design System** — Inter font, consistent color tokens, light & dark mode
- 📦 **76 UI Blocks** — Login, Dialogs, Stats, Onboarding, Forms, File Upload, Tables, AI Chat, Sidebar, Grid List, Command Menu
- 🌙 **Dark Mode** — Every block supports light and dark themes out of the box
- 🔌 **Zero state management** — No Riverpod, no Provider. Use your own.
- 📱 **Flutter 3.x+** — Compatible with iOS, Android, Web, Desktop

---

## 📦 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  blocks_flutter:
    git:
      url: https://github.com/019Warinthon/blocks_flutter
    # or local:
    # path: ../blocks_flutter
```

Then run:

```bash
flutter pub get
```

---

## 🚀 Quick Start

```dart
import 'package:blocks_flutter/blocks_flutter.dart';

// Apply the theme
MaterialApp(
  theme: AppTheme.light(),
  darkTheme: AppTheme.dark(),
  themeMode: ThemeMode.system,
  home: LoginScreen(),
)

// Use any block directly
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Login01();          // Email + Google login
    // or
    return StatsCard();        // Stats dashboard
    // or
    return CommandMenu01();    // Command palette
  }
}
```

---

## 🗂️ Block Categories

### 🔐 Login & Signup (9 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| login-01 | `Login01` | Email + Google |
| login-02 | `Login02` | Email, Password + Google |
| login-03 | `Login03` | Email + Password |
| login-04 | `Login04` | Social Buttons |
| login-05 | `Login05` | Card Signup Form |
| login-06 | `Login06` | Magic Link + SSO |
| login-07 | `Login07` | Full Page with Icons |
| login-08 | `Login08` | SSO |
| login-09 | `Login09` | Signup with Role Selection |

### 💬 Dialogs (12 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| dialog-01 | `Dialog01.show(context)` | Confirmation |
| dialog-02 | `Dialog02.show(context)` | Warning Icon |
| dialog-03 | `Dialog03.show(context)` | Input Field |
| dialog-04 | `Dialog04.show(context)` | Two Buttons |
| dialog-05 | `Dialog05.show(context)` | Password Confirmation |
| dialog-06 | `Dialog06.show(context)` | Privacy Toggle |
| dialog-07 | `Dialog07.show(context)` | Member List |
| dialog-08 | `Dialog08.show(context)` | Link Share + Toggles |
| dialog-09 | `Dialog09.show(context)` | Calendar + Time Picker |
| dialog-10 | `Dialog10.show(context)` | Multi-Step Wizard |
| dialog-11 | `Dialog11.show(context)` | Avatar Upload |
| dialog-12 | `Dialog12.show(context)` | Notification Preferences |

### 📊 Stats (15 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| stats-01 | `Stats01` | Stats with Trending |
| stats-02 | `Stats02` | Stats with Borders |
| stats-03 | `Stats03` | Stats with Card Layout |
| stats-04 | `Stats04` | Stats with Badges |
| stats-05 | `Stats05` | Stats with Links |
| stats-06 | `Stats06` | Stats with Status |
| stats-07 | `Stats07` | Stats with Circular Progress |
| stats-08 | `Stats08` | Stats Circular Progress + Links |
| stats-09 | `Stats09` | Stats with Progress |
| stats-10 | `Stats10` | Stats with Area Chart |
| stats-11 | `Stats11` | Stats Dashboard + Progress Bars |
| stats-12 | `Stats12` | Stats Usage Dashboard |
| stats-13 | `Stats13` | Stats with Segmented Progress |
| stats-14 | `Stats14` | Stats with Usage Breakdown |
| stats-15 | `Stats15` | Stats with Value Breakdown |

### 🚀 Onboarding (7 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| onboarding-01 | `Onboarding01` | Onboarding Flow |
| onboarding-02 | `Onboarding02` | Workspace Setup |
| onboarding-03 | `Onboarding03` | Steps with Progress |
| onboarding-04 | `Onboarding04` | Accordion |
| onboarding-05 | `Onboarding05` | Activity Feed |
| onboarding-06 | `Onboarding06` | Timeline |
| onboarding-07 | `Onboarding07` | Deploy Pipeline |

### 📋 Form Layout (5 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| form-01 | `Form01` | Form with Workspace Fields |
| form-02 | `Form02` | Form with Side Labels |
| form-03 | `Form03` | Form with Checkbox Settings |
| form-04 | `Form04` | Form with Package Selection |
| form-05 | `Form05` | Form with Plan Selection |

### 📁 File Upload (6 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| file-upload-01 | `FileUpload01` | File Upload with Preview |
| file-upload-02 | `FileUpload02` | File Upload Simple |
| file-upload-03 | `FileUpload03` | Multi-File Dropzone |
| file-upload-04 | `FileUpload04` | Drag & Drop |
| file-upload-05 | `FileUpload05` | Upload with Progress |
| file-upload-06 | `FileUpload06` | Upload with Status Sections |

### 📑 Tables (5 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| table-01 | `Table01` | Table with Accordion |
| table-02 | `Table02` | Table with Actions |
| table-03 | `Table03` | Table with Filters |
| table-04 | `Table04` | Table with Grouped Rows |
| table-05 | `Table05` | Data Table |

### 🤖 AI Chat (5 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| ai-01 | `Ai01` | AI Chat with Voice Input |
| ai-02 | `Ai02` | AI Chat with Model Selection |
| ai-03 | `Ai03` | AI Chat Compact Interface |
| ai-04 | `Ai04` | AI Chat with File Attachments |
| ai-05 | `Ai05` | AI Elements Chat |

### 🗂️ Sidebar (6 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| sidebar-01 | `Sidebar01` | Collapsible Sections |
| sidebar-02 | `Sidebar02` | Dashboard Inset |
| sidebar-03 | `Sidebar03` | Dashboard Floating |
| sidebar-04 | `Sidebar04` | Double-Sided Mail |
| sidebar-05 | `Sidebar05` | Double-Sided |
| sidebar-06 | `Sidebar06` | Sidebar Replacement |

### 🔲 Grid List (3 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| grid-list-01 | `GridList01` | Grid List with Dropdown |
| grid-list-02 | `GridList02` | Grid List with Links |
| grid-list-03 | `GridList03` | Grid List with Icons |

### ⌨️ Command Menu (3 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| command-menu-01 | `CommandMenu01` | Command Menu with Groups |
| command-menu-02 | `CommandMenu02` | Command Menu with Keyboard Shortcuts |
| command-menu-03 | `CommandMenu03` | Command Menu with Docs Search |

---

## 🎨 Design System

### Theme

```dart
// Apply theme in MaterialApp
theme: AppTheme.light(),
darkTheme: AppTheme.dark(),
```

### Colors

```dart
// Light mode
AppColors.backgroundLight   // #FFFFFF
AppColors.foregroundLight   // #09090B
AppColors.cardLight         // #FFFFFF
AppColors.primaryLight      // #18181B
AppColors.secondaryLight    // #F4F4F5
AppColors.mutedForegroundLight // #71717A
AppColors.borderLight       // #E4E4E7
AppColors.destructiveLight  // #EF4444

// Dark mode
AppColors.backgroundDark    // #09090B
AppColors.foregroundDark    // #FAFAFA
AppColors.cardDark          // #18181B
AppColors.secondaryDark     // #27272A
AppColors.borderDark        // #27272A

// Semantic
AppColors.success           // #22C55E
AppColors.warning           // #F59E0B
AppColors.info              // #3B82F6

// Spacing
AppColors.spacingSm         // 8.0
AppColors.spacingMd         // 16.0
AppColors.spacingLg         // 24.0

// Radius
AppColors.radiusMd          // 8.0
AppColors.radiusLg          // 10.0
AppColors.radiusXl          // 14.0
```

### Typography

```dart
AppTextStyles.h1(color: fg)
AppTextStyles.h2(color: fg)
AppTextStyles.h3(color: fg)
AppTextStyles.h4(color: fg)
AppTextStyles.body(color: fg)
AppTextStyles.bodySmall(color: muted)
AppTextStyles.label(color: fg)
AppTextStyles.labelLarge(color: fg)
AppTextStyles.caption(color: muted)
```

### Base Widgets

```dart
// Button
BlocksButton(
  label: 'Sign In',
  onPressed: () {},
  variant: BlocksButtonVariant.primary,
)

// Input
BlocksInput(
  label: 'Email',
  hint: 'you@example.com',
  onChanged: (v) {},
)

// Card
BlocksCard(child: Text('Content'))

// Badge
BlocksBadge(label: 'New', variant: BlocksBadgeVariant.success)

// Avatar
BlocksAvatar(name: 'John Doe', imageUrl: '...')
```

---

## 📱 Example App

The `example/` directory contains a full showcase app:

```bash
cd example
flutter pub get
flutter run
```

---

## 📄 License

MIT © 2025 blocks_flutter contributors
