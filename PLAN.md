# 📦 Flutter Blocks — Master Plan (Package)

> เป้าหมาย: สร้าง **Flutter Package** ที่ project อื่นๆ สามารถ import แล้วใช้ได้เลย
> อ้างอิง Web: [blocks.so](https://blocks.so) (Next.js UI blocks)

---

## 🎯 เป้าหมายสุดท้าย

```yaml
# project อื่นเอาไปใช้แบบนี้
dependencies:
  blocks_flutter:
    path: ../blocks_flutter # local
    # หรือ
    git:
      url: https://github.com/xxx/blocks_flutter
    # หรือ (ถ้า publish pub.dev)
    # blocks_flutter: ^1.0.0
```

```dart
// แล้วใช้ได้เลย ไม่ต้อง copy code
import 'package:blocks_flutter/blocks_flutter.dart';

LoginScreen()
BlocksButton(label: 'Sign in')
StatsCard(title: 'Revenue', value: '\$12,450')
```

---

## 🗺️ โครงสร้างไฟล์ (Package Structure)

```
blocks_flutter/
│
├── PLAN.md                            ← 📌 ไฟล์นี้ (กันหลง)
├── pubspec.yaml                       ← package metadata
├── README.md                          ← อธิบายวิธีใช้
├── CHANGELOG.md
├── LICENSE
│
├── lib/
│   ├── blocks_flutter.dart            ← 📌 main export (import จุดเดียวครบ)
│   │
│   └── src/
│       ├── theme/
│       │   ├── app_colors.dart        ← Color tokens
│       │   ├── app_text_styles.dart   ← TextStyle tokens
│       │   └── app_theme.dart         ← ThemeData light/dark
│       │
│       ├── widgets/                   ← Base reusable widgets
│       │   ├── blocks_button.dart
│       │   ├── blocks_input.dart
│       │   ├── blocks_card.dart
│       │   ├── blocks_badge.dart
│       │   └── blocks_avatar.dart
│       │
│       └── blocks/                    ← UI Blocks (76 total)
│           ├── login/                 ← 9 blocks
│           ├── dialogs/               ← 12 blocks
│           ├── stats/                 ← 15 blocks
│           ├── onboarding/            ← 7 blocks
│           ├── form_layout/           ← 5 blocks
│           ├── file_upload/           ← 6 blocks
│           ├── tables/                ← 5 blocks
│           ├── ai_chat/               ← 5 blocks
│           ├── sidebar/               ← 6 blocks
│           ├── grid_list/             ← 3 blocks
│           └── command_menu/          ← 3 blocks
│
├── example/                           ← Showcase App (ดูตัวอย่างทุก block)
│   ├── pubspec.yaml
│   └── lib/
│       ├── main.dart
│       └── home_screen.dart
│
└── test/
    └── blocks_flutter_test.dart
```

---

## 📌 ไฟล์ `lib/blocks_flutter.dart` (Main Export)

```dart
library blocks_flutter;

// Theme
export 'src/theme/app_colors.dart';
export 'src/theme/app_text_styles.dart';
export 'src/theme/app_theme.dart';

// Base Widgets
export 'src/widgets/blocks_button.dart';
export 'src/widgets/blocks_input.dart';
export 'src/widgets/blocks_card.dart';
export 'src/widgets/blocks_badge.dart';
export 'src/widgets/blocks_avatar.dart';

// Blocks: Login (9)
export 'src/blocks/login/login_01.dart';
// ... ต่อไปจนครบ 76
```

---

## 📦 pubspec.yaml

```yaml
name: blocks_flutter
description: Beautiful Flutter UI blocks — ready to use
version: 1.0.0
# ไม่มี publish_to: none → พร้อม publish pub.dev
```

> **ไม่ใช้ Riverpod / go_router** — state management เป็นของ project ผู้ใช้เอง

---

## 🎨 Design System

### Colors (เลียนแบบ blocks.so)

| Token         | Light     | Dark      |
| ------------- | --------- | --------- |
| `background`  | `#FFFFFF` | `#09090B` |
| `foreground`  | `#09090B` | `#FAFAFA` |
| `card`        | `#FFFFFF` | `#18181B` |
| `primary`     | `#18181B` | `#FAFAFA` |
| `secondary`   | `#F4F4F5` | `#27272A` |
| `muted`       | `#F4F4F5` | `#27272A` |
| `muted-fg`    | `#71717A` | `#A1A1AA` |
| `border`      | `#E4E4E7` | `#27272A` |
| `destructive` | `#EF4444` | `#EF4444` |

### Typography

- **Font**: Inter (Google Fonts)
- **Sizes**: 12, 14, 16, 18, 20, 24, 30, 36px
- **Weights**: Regular(400), Medium(500), SemiBold(600), Bold(700)

### Spacing (8px grid)

- xs: 4 · sm: 8 · md: 16 · lg: 24 · xl: 32 · 2xl: 48

### Border Radius

- sm: 6 · md: 8 · lg: 10 · xl: 14 · full: 9999

---

## ✅ Progress Tracker

### Phase 1: Package Setup

- [x] `pubspec.yaml` — package mode (ไม่มี Riverpod)
- [x] `lib/blocks_flutter.dart` — main export file
- [x] `example/` — showcase app skeleton

### Phase 2: Theme

- [x] `lib/src/theme/app_colors.dart`
- [x] `lib/src/theme/app_text_styles.dart`
- [x] `lib/src/theme/app_theme.dart`

### Phase 3: Base Widgets

- [x] `lib/src/widgets/blocks_button.dart`
- [x] `lib/src/widgets/blocks_input.dart`
- [x] `lib/src/widgets/blocks_card.dart`
- [x] `lib/src/widgets/blocks_badge.dart`
- [x] `lib/src/widgets/blocks_avatar.dart`

### Phase 4: Login & Signup (9 blocks)

| #   | File                         | Name                       | Done |
| --- | ---------------------------- | -------------------------- | ---- |
| 01  | `blocks/login/login_01.dart` | Email + Google             | ✅   |
| 02  | `blocks/login/login_02.dart` | Email, Password + Google   | ✅   |
| 03  | `blocks/login/login_03.dart` | Email + Password           | ✅   |
| 04  | `blocks/login/login_04.dart` | Social Buttons             | ✅   |
| 05  | `blocks/login/login_05.dart` | Card Signup Form           | ✅   |
| 06  | `blocks/login/login_06.dart` | Magic Link + SSO           | ✅   |
| 07  | `blocks/login/login_07.dart` | Full Page with Icons       | ✅   |
| 08  | `blocks/login/login_08.dart` | SSO                        | ✅   |
| 09  | `blocks/login/login_09.dart` | Signup with Role Selection | ✅   |

### Phase 5: Dialogs (12 blocks)

| #   | File                            | Name                     | Done |
| --- | ------------------------------- | ------------------------ | ---- |
| 01  | `blocks/dialogs/dialog_01.dart` | Confirmation             | ✅   |
| 02  | `blocks/dialogs/dialog_02.dart` | Warning Icon             | ✅   |
| 03  | `blocks/dialogs/dialog_03.dart` | Input Field              | ✅   |
| 04  | `blocks/dialogs/dialog_04.dart` | Two Buttons              | ✅   |
| 05  | `blocks/dialogs/dialog_05.dart` | Password Confirmation    | ✅   |
| 06  | `blocks/dialogs/dialog_06.dart` | Privacy Toggle           | ✅   |
| 07  | `blocks/dialogs/dialog_07.dart` | Member List              | ✅   |
| 08  | `blocks/dialogs/dialog_08.dart` | Link Share + Toggles     | ✅   |
| 09  | `blocks/dialogs/dialog_09.dart` | Calendar + Time Picker   | ✅   |
| 10  | `blocks/dialogs/dialog_10.dart` | Multi-Step Wizard        | ✅   |
| 11  | `blocks/dialogs/dialog_11.dart` | Avatar Upload            | ✅   |
| 12  | `blocks/dialogs/dialog_12.dart` | Notification Preferences | ✅   |

### Phase 6: Stats (15 blocks)

| #   | File                         | Name                            | Done |
| --- | ---------------------------- | ------------------------------- | ---- |
| 01  | `blocks/stats/stats_01.dart` | Stats with Trending             | ✅   |
| 02  | `blocks/stats/stats_02.dart` | Stats with Borders              | ✅   |
| 03  | `blocks/stats/stats_03.dart` | Stats with Card Layout          | ✅   |
| 04  | `blocks/stats/stats_04.dart` | Stats with Badges               | ✅   |
| 05  | `blocks/stats/stats_05.dart` | Stats with Links                | ✅   |
| 06  | `blocks/stats/stats_06.dart` | Stats with Status               | ✅   |
| 07  | `blocks/stats/stats_07.dart` | Stats with Circular Progress    | ✅   |
| 08  | `blocks/stats/stats_08.dart` | Stats Circular Progress + Links | ✅   |
| 09  | `blocks/stats/stats_09.dart` | Stats with Progress             | ✅   |
| 10  | `blocks/stats/stats_10.dart` | Stats with Area Chart           | ✅   |
| 11  | `blocks/stats/stats_11.dart` | Stats Dashboard + Progress Bars | ✅   |
| 12  | `blocks/stats/stats_12.dart` | Stats Usage Dashboard           | ✅   |
| 13  | `blocks/stats/stats_13.dart` | Stats with Segmented Progress   | ✅   |
| 14  | `blocks/stats/stats_14.dart` | Stats with Usage Breakdown      | ✅   |
| 15  | `blocks/stats/stats_15.dart` | Stats with Value Breakdown      | ✅   |

### Phase 7: Onboarding (7 blocks)

| #   | File                                   | Name                | Done |
| --- | -------------------------------------- | ------------------- | ---- |
| 01  | `blocks/onboarding/onboarding_01.dart` | Onboarding          | ✅   |
| 02  | `blocks/onboarding/onboarding_02.dart` | Workspace Setup     | ✅   |
| 03  | `blocks/onboarding/onboarding_03.dart` | Steps with Progress | ✅   |
| 04  | `blocks/onboarding/onboarding_04.dart` | Accordion           | ✅   |
| 05  | `blocks/onboarding/onboarding_05.dart` | Activity Feed       | ✅   |
| 06  | `blocks/onboarding/onboarding_06.dart` | Timeline            | ✅   |
| 07  | `blocks/onboarding/onboarding_07.dart` | Deploy Pipeline     | ✅   |

### Phase 8: Form Layout (5 blocks)

| #   | File                              | Name                        | Done |
| --- | --------------------------------- | --------------------------- | ---- |
| 01  | `blocks/form_layout/form_01.dart` | Form with Workspace Fields  | ✅   |
| 02  | `blocks/form_layout/form_02.dart` | Form with Side Labels       | ✅   |
| 03  | `blocks/form_layout/form_03.dart` | Form with Checkbox Settings | ✅   |
| 04  | `blocks/form_layout/form_04.dart` | Form with Package Selection | ✅   |
| 05  | `blocks/form_layout/form_05.dart` | Form with Plan Selection    | ✅   |

### Phase 9: File Upload (6 blocks)

| #   | File                                     | Name                        | Done |
| --- | ---------------------------------------- | --------------------------- | ---- |
| 01  | `blocks/file_upload/file_upload_01.dart` | File Upload with Preview    | ✅   |
| 02  | `blocks/file_upload/file_upload_02.dart` | File Upload Simple          | ✅   |
| 03  | `blocks/file_upload/file_upload_03.dart` | Multi-File Dropzone         | ✅   |
| 04  | `blocks/file_upload/file_upload_04.dart` | Drag & Drop                 | ✅   |
| 05  | `blocks/file_upload/file_upload_05.dart` | Upload with Progress        | ✅   |
| 06  | `blocks/file_upload/file_upload_06.dart` | Upload with Status Sections | ✅   |

### Phase 10: Tables (5 blocks)

| #   | File                          | Name                    | Done |
| --- | ----------------------------- | ----------------------- | ---- |
| 01  | `blocks/tables/table_01.dart` | Table with Accordion    | ✅   |
| 02  | `blocks/tables/table_02.dart` | Table with Actions      | ✅   |
| 03  | `blocks/tables/table_03.dart` | Table with Filters      | ✅   |
| 04  | `blocks/tables/table_04.dart` | Table with Grouped Rows | ✅   |
| 05  | `blocks/tables/table_05.dart` | Data Table              | ✅   |

### Phase 11: AI Chat (5 blocks)

| #   | File                        | Name                          | Done |
| --- | --------------------------- | ----------------------------- | ---- |
| 01  | `blocks/ai_chat/ai_01.dart` | AI Chat with Voice Input      | ✅   |
| 02  | `blocks/ai_chat/ai_02.dart` | AI Chat with Model Selection  | ✅   |
| 03  | `blocks/ai_chat/ai_03.dart` | AI Chat Compact Interface     | ✅   |
| 04  | `blocks/ai_chat/ai_04.dart` | AI Chat with File Attachments | ✅   |
| 05  | `blocks/ai_chat/ai_05.dart` | AI Elements Chat              | ✅   |

### Phase 12: Sidebar (6 blocks)

| #   | File                             | Name                 | Done |
| --- | -------------------------------- | -------------------- | ---- |
| 01  | `blocks/sidebar/sidebar_01.dart` | Collapsible Sections | ✅   |
| 02  | `blocks/sidebar/sidebar_02.dart` | Dashboard Inset      | ✅   |
| 03  | `blocks/sidebar/sidebar_03.dart` | Dashboard Floating   | ✅   |
| 04  | `blocks/sidebar/sidebar_04.dart` | Double-Sided Mail    | ✅   |
| 05  | `blocks/sidebar/sidebar_05.dart` | Double-Sided         | ✅   |
| 06  | `blocks/sidebar/sidebar_06.dart` | Sidebar Replacement  | ✅   |

### Phase 13: Grid List (3 blocks)

| #   | File                                 | Name                    | Done |
| --- | ------------------------------------ | ----------------------- | ---- |
| 01  | `blocks/grid_list/grid_list_01.dart` | Grid List with Dropdown | ✅   |
| 02  | `blocks/grid_list/grid_list_02.dart` | Grid List with Links    | ✅   |
| 03  | `blocks/grid_list/grid_list_03.dart` | Grid List with Icons    | ✅   |

### Phase 14: Command Menu (3 blocks)

| #   | File                                       | Name                                 | Done |
| --- | ------------------------------------------ | ------------------------------------ | ---- |
| 01  | `blocks/command_menu/command_menu_01.dart` | Command Menu with Groups             | ✅   |
| 02  | `blocks/command_menu/command_menu_02.dart` | Command Menu with Keyboard Shortcuts | ✅   |
| 03  | `blocks/command_menu/command_menu_03.dart` | Command Menu with Docs Search        | ✅   |

### Phase 15: Example App

- [x] `example/pubspec.yaml`
- [x] `example/lib/main.dart`
- [x] `example/lib/home_screen.dart`

### Phase 16: Documentation

- [x] `README.md`
- [x] `CHANGELOG.md`
- [x] `LICENSE`

---

## 📊 Summary

| Category       | Blocks | Status      |
| -------------- | ------ | ----------- |
| Login & Signup | 9      | ✅ Done     |
| Dialogs        | 12     | ✅ Done     |
| Stats          | 15     | ✅ Done     |
| Onboarding     | 7      | ✅ Done     |
| Form Layout    | 5      | ✅ Done     |
| File Upload    | 6      | ✅ Done     |
| Tables         | 5      | ✅ Done     |
| AI Chat        | 5      | ✅ Done     |
| Sidebar        | 6      | ✅ Done     |
| Grid List      | 3      | ✅ Done     |
| Command Menu   | 3      | ✅ Done     |
| **Total**      | **76** | **76 / 76** |

---

## 📱 Example App Architecture

> `example/` คือ Showcase App สำหรับดูตัวอย่างทุก block — แยกออกจาก package

### Dependencies (example/pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  blocks_flutter:
    path: ../ # ← import package ที่เราสร้าง
  go_router: ^15.1.2 # navigation
```

### โครงสร้างไฟล์

```
example/
├── pubspec.yaml
└── lib/
    ├── main.dart              ← runApp + go_router setup
    └── home_screen.dart       ← grid แสดง 11 categories
```

### UI Flow

```
📱 Home Screen
   Grid ของ 11 categories
   (Login, Dialogs, Stats, ...)
        ↓ กด category
📱 Category Screen
   List ของ blocks ใน category
   (login-01, login-02, ...)
        ↓ กด block
📱 Block Screen
   เห็น UI เต็มจอ ✅
```

### State Management ของ Example App

- **ไม่มี** — ใช้ `StatelessWidget` ธรรมดา
- Navigation ใช้ `go_router`
- ไม่ต้องการ Riverpod / Provider
