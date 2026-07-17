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

| Block | Widget | Description |
|-------|--------|-------------|
| login-01 | `LoginEmailGoogle` | Email + Google |
| login-02 | `LoginEmailPasswordGoogle` | Email, Password + Google |
| login-03 | `LoginEmailPassword` | Email + Password |
| login-04 | `LoginSocialButtons` | Social Buttons |
| login-05 | `LoginCardSignup` | Card Signup Form |
| login-06 | `LoginMagicLink` | Magic Link + SSO |
| login-07 | `LoginFullPage` | Full Page with Icons |
| login-08 | `LoginSSO` | SSO |
| login-09 | `LoginRoleSelection` | Signup with Role Selection |

### 💬 Dialogs (12 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| dialog-01 | `DialogConfirmation.show(context)` | Confirmation |
| dialog-02 | `DialogWarning.show(context)` | Warning Icon |
| dialog-03 | `DialogInputField.show(context)` | Input Field |
| dialog-04 | `DialogTwoButtons.show(context)` | Two Buttons |
| dialog-05 | `DialogPasswordConfirm.show(context)` | Password Confirmation |
| dialog-06 | `DialogPrivacyToggle.show(context)` | Privacy Toggle |
| dialog-07 | `DialogMemberList.show(context)` | Member List |
| dialog-08 | `DialogLinkShare.show(context)` | Link Share + Toggles |
| dialog-09 | `DialogCalendar.show(context)` | Calendar + Time Picker |
| dialog-10 | `DialogMultiStep.show(context)` | Multi-Step Wizard |
| dialog-11 | `DialogAvatarUpload.show(context)` | Avatar Upload |
| dialog-12 | `DialogNotificationPrefs.show(context)` | Notification Preferences |

### 📊 Stats (15 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| stats-01 | `StatsTrending` | Stats with Trending |
| stats-02 | `StatsBorders` | Stats with Borders |
| stats-03 | `StatsCardLayout` | Stats with Card Layout |
| stats-04 | `StatsBadges` | Stats with Badges |
| stats-05 | `StatsLinks` | Stats with Links |
| stats-06 | `StatsStatus` | Stats with Status |
| stats-07 | `StatsCircularProgress` | Stats with Circular Progress |
| stats-08 | `StatsCircularLinks` | Stats Circular Progress + Links |
| stats-09 | `StatsProgress` | Stats with Progress |
| stats-10 | `StatsAreaChart` | Stats with Area Chart |
| stats-11 | `StatsDashboard` | Stats Dashboard + Progress Bars |
| stats-12 | `StatsUsageDashboard` | Stats Usage Dashboard |
| stats-13 | `StatsSegmented` | Stats with Segmented Progress |
| stats-14 | `StatsUsageBreakdown` | Stats with Usage Breakdown |
| stats-15 | `StatsValueBreakdown` | Stats with Value Breakdown |

### 🚀 Onboarding (7 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| onboarding-01 | `OnboardingFlow` | Onboarding Flow |
| onboarding-02 | `OnboardingWorkspace` | Workspace Setup |
| onboarding-03 | `OnboardingSteps` | Steps with Progress |
| onboarding-04 | `OnboardingAccordion` | Accordion |
| onboarding-05 | `OnboardingActivityFeed` | Activity Feed |
| onboarding-06 | `OnboardingTimeline` | Timeline |
| onboarding-07 | `OnboardingDeployPipeline` | Deploy Pipeline |

### 📋 Form Layout (5 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| form-01 | `FormWorkspaceFields` | Form with Workspace Fields |
| form-02 | `FormSideLabels` | Form with Side Labels |
| form-03 | `FormCheckboxSettings` | Form with Checkbox Settings |
| form-04 | `FormPackageSelection` | Form with Package Selection |
| form-05 | `FormPlanSelection` | Form with Plan Selection |

### 📁 File Upload (6 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| file-upload-01 | `FileUploadPreview` | File Upload with Preview |
| file-upload-02 | `FileUploadSimple` | File Upload Simple |
| file-upload-03 | `FileUploadMultiDropzone` | Multi-File Dropzone |
| file-upload-04 | `FileUploadDragDrop` | Drag & Drop |
| file-upload-05 | `FileUploadProgress` | Upload with Progress |
| file-upload-06 | `FileUploadStatusSections` | Upload with Status Sections |

### 📑 Tables (5 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| table-01 | `TableAccordion` | Table with Accordion |
| table-02 | `TableActions` | Table with Actions |
| table-03 | `TableFilters` | Table with Filters |
| table-04 | `TableGroupedRows` | Table with Grouped Rows |
| table-05 | `TableData` | Data Table |

### 🤖 AI Chat (5 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| ai-01 | `AiChatVoice` | AI Chat with Voice Input |
| ai-02 | `AiChatModelSelect` | AI Chat with Model Selection |
| ai-03 | `AiChatCompact` | AI Chat Compact Interface |
| ai-04 | `AiChatFileAttach` | AI Chat with File Attachments |
| ai-05 | `AiChatElements` | AI Elements Chat |

### 🗂️ Sidebar (6 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| sidebar-01 | `SidebarCollapsible` | Collapsible Sections |
| sidebar-02 | `SidebarDashboardInset` | Dashboard Inset |
| sidebar-03 | `SidebarDashboardFloat` | Dashboard Floating |
| sidebar-04 | `SidebarDoubleMail` | Double-Sided Mail |
| sidebar-05 | `SidebarDouble` | Double-Sided |
| sidebar-06 | `SidebarReplacement` | Sidebar Replacement |

### 🔲 Grid List (3 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| grid-list-01 | `GridListDropdown` | Grid List with Dropdown |
| grid-list-02 | `GridListLinks` | Grid List with Links |
| grid-list-03 | `GridListIcons` | Grid List with Icons |

### ⌨️ Command Menu (3 blocks)

| Block | Widget | Description |
|-------|--------|-------------|
| command-menu-01 | `CommandMenuGroups` | Command Menu with Groups |
| command-menu-02 | `CommandMenuShortcuts` | Command Menu with Keyboard Shortcuts |
| command-menu-03 | `CommandMenuDocsSearch` | Command Menu with Docs Search |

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
