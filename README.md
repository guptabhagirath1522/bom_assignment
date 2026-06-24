# ManuTrack — Mini Manufacturing Module

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.44.3-02569B?logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-3.12.2-0175C2?logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-brightgreen" />
  <img src="https://img.shields.io/badge/State-Riverpod-purple" />
  <img src="https://img.shields.io/badge/DB-Drift%20SQLite-orange" />
</p>

A production-grade Flutter mobile application for factory operators that covers the complete manufacturing workflow: BOM creation, production batch management, material requirement calculation, production completion, and variance analysis.

---

## ✨ Features

### Module 1 & 2 — Bill of Materials (BOM)
- Create BOMs with a name and finished product
- Add multiple raw material components dynamically
- Duplicate material name validation
- View all BOMs with component count
- Full BOM detail with formatted components table
- Edit and delete BOMs

### Module 3 — Production Batch Creation
- Create production batches with batch number, product, expected quantity
- Auto-generated batch numbers (BATCH-XXXXXX)
- Live material requirements preview while creating

### Module 4 — Material Requirement Calculation
- Automatic calculation: `qty_per_unit × expected_quantity`
- Displayed in a formatted table on batch detail screen
- Dynamic (recalculates immediately)

### Module 5 — Production Completion
- Record actual quantity produced
- Validation: actual qty cannot exceed expected qty
- Marks batch as "Completed"

### Module 6 — Variance Analysis
- Auto-computed variance: `expected − actual`
- Animated variance banner appears instantly
- 5 variance reason options (dropdown)
- Free-text remarks field
- Variance reason is mandatory when variance > 0

---

## Architecture

```
Clean Architecture + Feature-First Folder Structure

lib/
├── core/
│   ├── database/         # Drift ORM — tables, DAOs, seed data
│   ├── router/           # GoRouter — declarative navigation
│   ├── theme/            # Material 3 design system (Inter font)
│   ├── utils/            # Validators, formatters, enums
│   └── widgets/          # Shared reusable UI components
│
├── features/
│   ├── dashboard/        # Shell with NavigationBar
│   ├── bom/
│   │   ├── providers/    # Riverpod providers
│   │   └── screens/      # BomListScreen, BomFormScreen, BomDetailScreen
│   ├── batch/
│   │   ├── providers/
│   │   └── screens/      # BatchListScreen, BatchFormScreen, BatchDetailScreen
│   └── production/
│       └── screens/      # ProductionCompletionScreen
│
└── main.dart
```

**State Management**: Riverpod 2.x with riverpod_annotation code generation
**Local Database**: Drift (type-safe SQLite ORM)
**Navigation**: GoRouter (declarative)
**UI**: Material 3 + Google Fonts (Inter)

---

## Getting Started

### Prerequisites

| Tool | Version |
|---|---|
| Flutter | 3.44.3+ |
| Dart | 3.12.2+ |
| Android SDK | API 21+ |

### Installation

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate code (Drift + Riverpod)
dart run build_runner build --delete-conflicting-outputs

# 3. Run the app
flutter run
```

### APK Build

```bash
# Release APK
flutter build apk --release

# Output: build/app/outputs/flutter-apk/app-release.apk
```

---

## Dependencies

| Package | Version | Purpose |
|---|---|---|
| flutter_riverpod | ^2.6.1 | State management |
| riverpod_annotation | ^2.6.1 | Code-gen annotations |
| drift | ^2.23.0 | Type-safe SQLite ORM |
| sqlite3_flutter_libs | ^0.5.24 | SQLite native libs |
| go_router | ^14.8.1 | Declarative navigation |
| google_fonts | ^6.2.1 | Inter typography |
| uuid | ^4.5.1 | Batch number generation |
| path_provider | ^2.1.4 | Database file path |

---

## Database Design

See DATABASE_DESIGN.md for the full ER diagram and table descriptions.

---

## Validation Rules

| Rule | Where |
|---|---|
| BOM Name required | BOM Form |
| Product required | BOM Form, Batch Form |
| At least 1 component required | BOM Form |
| No duplicate materials | BOM Form |
| Expected qty > 0 | Batch Form |
| Actual qty cannot exceed expected qty | Production Completion |
| Variance reason mandatory | Production Completion |

---

## Design System

- **Primary**: Deep Indigo #3730A3
- **Accent**: Amber #F59E0B
- **Success**: Emerald #10B981
- **Error**: Red #EF4444
- **Font**: Inter (Google Fonts)
- **Touch targets**: Min 48x48dp (Material accessibility)
- **Themes**: Light and Dark (system-adaptive)

---

## Sample Data

The app seeds the following sample data on first launch:

**Product**: Floor Cleaner 1L
**BOM**: Floor Cleaner 1L - Standard BOM

| Material | Qty/Unit |
|---|---|
| Chemical A | 0.8 L |
| Fragrance | 0.05 L |
| Bottle | 1 |
| Cap | 1 |
