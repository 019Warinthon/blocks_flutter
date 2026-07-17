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
  home: LoginEmailGoogle(),
)

// Use any block directly
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LoginEmailGoogle();     // Email + Google login
    // or
    return StatsDashboard();       // Stats dashboard
    // or
    return CommandMenuGroups();    // Command palette
  }
}
```

---

## 🗂️ Block Categories

### 🔐 Login & Signup (9 blocks)

| Widget | Description |
|--------|-------------|
| `LoginEmailGoogle` | Email + Google |
| `LoginEmailPasswordGoogle` | Email, Password + Google |
| `LoginEmailPassword` | Email + Password |
| `LoginSocialButtons` | Social Buttons |
| `LoginCardSignup` | Card Signup Form |
| `LoginMagicLink` | Magic Link + SSO |
| `LoginFullPage` | Full Page with Icons |
| `LoginSSO` | SSO |
| `LoginRoleSelection` | Signup with Role Selection |

### 💬 Dialogs (12 blocks)

| Widget | Description |
|--------|-------------|
| `DialogConfirmation.show(context)` | Confirmation |
| `DialogWarning.show(context)` | Warning Icon |
| `DialogInputField.show(context)` | Input Field |
| `DialogTwoButtons.show(context)` | Two Buttons |
| `DialogPasswordConfirm.show(context)` | Password Confirmation |
| `DialogPrivacyToggle.show(context)` | Privacy Toggle |
| `DialogMemberList.show(context)` | Member List |
| `DialogLinkShare.show(context)` | Link Share + Toggles |
| `DialogCalendar.show(context)` | Calendar + Time Picker |
| `DialogMultiStep.show(context)` | Multi-Step Wizard |
| `DialogAvatarUpload.show(context)` | Avatar Upload |
| `DialogNotificationPrefs.show(context)` | Notification Preferences |

### 📊 Stats (15 blocks)

| Widget | Description |
|--------|-------------|
| `StatsTrending` | Stats with Trending |
| `StatsBorders` | Stats with Borders |
| `StatsCardLayout` | Stats with Card Layout |
| `StatsBadges` | Stats with Badges |
| `StatsLinks` | Stats with Links |
| `StatsStatus` | Stats with Status |
| `StatsCircularProgress` | Stats with Circular Progress |
| `StatsCircularLinks` | Stats Circular Progress + Links |
| `StatsProgress` | Stats with Progress |
| `StatsAreaChart` | Stats with Area Chart |
| `StatsDashboard` | Stats Dashboard + Progress Bars |
| `StatsUsageDashboard` | Stats Usage Dashboard |
| `StatsSegmented` | Stats with Segmented Progress |
| `StatsUsageBreakdown` | Stats with Usage Breakdown |
| `StatsValueBreakdown` | Stats with Value Breakdown |

### 🚀 Onboarding (7 blocks)

| Widget | Description |
|--------|-------------|
| `OnboardingFlow` | Onboarding Flow |
| `OnboardingWorkspace` | Workspace Setup |
| `OnboardingSteps` | Steps with Progress |
| `OnboardingAccordion` | Accordion |
| `OnboardingActivityFeed` | Activity Feed |
| `OnboardingTimeline` | Timeline |
| `OnboardingDeployPipeline` | Deploy Pipeline |

### 📋 Form Layout (5 blocks)

| Widget | Description |
|--------|-------------|
| `FormWorkspaceFields` | Form with Workspace Fields |
| `FormSideLabels` | Form with Side Labels |
| `FormCheckboxSettings` | Form with Checkbox Settings |
| `FormPackageSelection` | Form with Package Selection |
| `FormPlanSelection` | Form with Plan Selection |

### 📁 File Upload (6 blocks)

| Widget | Description |
|--------|-------------|
| `FileUploadPreview` | File Upload with Preview |
| `FileUploadSimple` | File Upload Simple |
| `FileUploadMultiDropzone` | Multi-File Dropzone |
| `FileUploadDragDrop` | Drag & Drop |
| `FileUploadProgress` | Upload with Progress |
| `FileUploadStatusSections` | Upload with Status Sections |

### 📑 Tables (5 blocks)

| Widget | Description |
|--------|-------------|
| `TableAccordion` | Table with Accordion |
| `TableActions` | Table with Actions |
| `TableFilters` | Table with Filters |
| `TableGroupedRows` | Table with Grouped Rows |
| `TableData` | Data Table |

### 🤖 AI Chat (5 blocks)

| Widget | Description |
|--------|-------------|
| `AiChatVoice` | AI Chat with Voice Input |
| `AiChatModelSelect` | AI Chat with Model Selection |
| `AiChatCompact` | AI Chat Compact Interface |
| `AiChatFileAttach` | AI Chat with File Attachments |
| `AiChatElements` | AI Elements Chat |

### 🗂️ Sidebar (6 blocks)

| Widget | Description |
|--------|-------------|
| `SidebarCollapsible` | Collapsible Sections |
| `SidebarDashboardInset` | Dashboard Inset |
| `SidebarDashboardFloat` | Dashboard Floating |
| `SidebarDoubleMail` | Double-Sided Mail |
| `SidebarDouble` | Double-Sided |
| `SidebarReplacement` | Sidebar Replacement |

### 🔲 Grid List (3 blocks)

| Widget | Description |
|--------|-------------|
| `GridListDropdown` | Grid List with Dropdown |
| `GridListLinks` | Grid List with Links |
| `GridListIcons` | Grid List with Icons |

### ⌨️ Command Menu (3 blocks)

| Widget | Description |
|--------|-------------|
| `CommandMenuGroups` | Command Menu with Groups |
| `CommandMenuShortcuts` | Command Menu with Keyboard Shortcuts |
| `CommandMenuDocsSearch` | Command Menu with Docs Search |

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
AppColors.backgroundLight      // #FFFFFF
AppColors.foregroundLight      // #09090B
AppColors.cardLight            // #FFFFFF
AppColors.primaryLight         // #18181B
AppColors.secondaryLight       // #F4F4F5
AppColors.mutedForegroundLight // #71717A
AppColors.borderLight          // #E4E4E7
AppColors.destructiveLight     // #EF4444

// Dark mode
AppColors.backgroundDark       // #09090B
AppColors.foregroundDark       // #FAFAFA
AppColors.cardDark             // #18181B
AppColors.secondaryDark        // #27272A
AppColors.borderDark           // #27272A

// Semantic
AppColors.success              // #22C55E
AppColors.warning              // #F59E0B
AppColors.info                 // #3B82F6

// Spacing
AppColors.spacingSm            // 8.0
AppColors.spacingMd            // 16.0
AppColors.spacingLg            // 24.0

// Radius
AppColors.radiusMd             // 8.0
AppColors.radiusLg             // 10.0
AppColors.radiusXl             // 14.0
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
