# 🎯 Medication Scanner UI - Navigation Map

## Screen Hierarchy & Flow

```
┌─────────────────────────────────────────────────────────────┐
│                         App Entry                           │
│                   (AppNavigator)                            │
└──────────────────────────┬──────────────────────────────────┘
                           │
                    ┌──────┴──────┐
                    │             │
            ┌───────▼─────┐   ┌───▼────────┐
            │ HomeScreen  │   │  Routing   │
            └───────┬─────┘   │ (main.dart)│
                    │         └────────────┘
        ┌───────────┼───────────┐
        │           │           │
    ┌───▼────┐  ┌───▼──────┐  ┌▼─────────────┐
    │Scanning│  │ History  │  │   Profile    │
    │Screen  │  │ Screen   │  │   Screen     │
    └───┬────┘  └──────────┘  └──────────────┘
        │
   ┌────▼──────┐
   │ Processing│  (Simulated AI)
   └────┬──────┘
        │
   ┌────▼───────┐
   │Results     │
   │ Screen     │
   └────┬───────┘
        │
   ┌────▼──────────┐
   │ Save to Home  │
   │ or Discard    │
   └───────────────┘
```

## Screen Overview & Component Map

### 1️⃣ **HomeScreen** 
**Purpose**: Dashboard, quick actions, recent activity  
**Components**:
- Header (Greeting + Profile icon)
- Main CTA card (Gradient, Scan Medication)
- Activity stats (3 cards)
- Recent scans list (3 items with allergy indicator)

**Navigation Out**:
- → ScanningScreen (Tap scan card)
- → HistoryScreen (Tap "View All")
- → UserProfileScreen (Tap profile icon)

**Key Widgets**:
- `Text` (greeting, stats, labels)
- `Container` (gradient card, stat tiles)
- `GestureDetector` (tap handlers)
- `Icon` (Material Icons)

---

### 2️⃣ **ScanningScreen**
**Purpose**: Camera preview with ML Kit visualization  
**Components**:
- Full-screen camera (placeholder)
- Animated scan frame (corners + line)
- Instruction overlay
- Large capture button
- Close button (AppBar)

**Navigation Out**:
- → Processing (Tap capture)
- → HomeScreen (Tap close)

**Key Widgets**:
- `CustomPaint` (animated scan frame)
- `Stack` (overlay layers)
- `AnimationController` (scan line animation)
- `GestureDetector` (button interactions)

---

### 3️⃣ **ResultsScreen**
**Purpose**: Display analysis results with warnings  
**Components**:
- Close button (AppBar)
- Allergy alert card (if applicable)
- Medication info card
- Instructions section
- Warnings section
- Save/Discard buttons

**Navigation Out**:
- → HomeScreen (Tap save or discard)

**Key Widgets**:
- `WarningCard` (allergy alerts)
- `Card` (medication info container)
- `SlideTransition` + `FadeTransition` (entry animation)
- `Column` (vertical layout)
- `ElevatedButton` + `OutlinedButton` (actions)

---

### 4️⃣ **HistoryScreen**
**Purpose**: View and manage medication history  
**Components**:
- Back button (AppBar)
- Filter buttons (All, Allergies, Safe)
- Medication list (dynamic)
- Empty state message (if no medications)

**Navigation Out**:
- → HomeScreen (Tap back)
- → DetailView (Tap medication - optional)

**Key Widgets**:
- `ListView.builder` (dynamic list)
- `MedicationCard` (list items)
- `FilterButton` (category selection)
- `GestureDetector` (interactions)

---

### 5️⃣ **UserProfileScreen**
**Purpose**: User profile & allergy management  
**Components**:
- Profile header (name, edit button)
- Health stats (scans, allergies)
- Allergy list (with edit mode)
- Add allergy input (in edit mode)
- Settings menu

**Navigation Out**:
- → HomeScreen (Tap back)

**Key Widgets**:
- `TextField` (name, allergy input)
- `Container` (gradient profile card)
- `GestureDetector` (edit mode toggle)
- `ListView` (allergy list)
- `IconButton` (add/remove actions)

---

## Widget Dependency Tree

```
main.dart
├── MedicationScannerApp (MaterialApp)
│   └── AppNavigator (StatefulWidget)
│       ├── HomeScreen
│       │   └── (uses basic Material widgets)
│       │
│       ├── ScanningScreen
│       │   └── ScanFramePainter (CustomPaint)
│       │
│       ├── ResultsScreen
│       │   ├── WarningCard
│       │   ├── SlideTransition
│       │   └── FadeTransition
│       │
│       ├── HistoryScreen
│       │   └── MedicationCard (ListView)
│       │
│       ├── AIProcessingCard
│       │   └── AnimatedBuilder
│       │
│       └── UserProfileScreen
│           └── (Form with TextField)
│
presentation/theme/
└── AppTheme (static ThemeData)
```

## Widget Imports & Access

```dart
// In any screen, import theme:
import 'package:my_app/presentation/theme/app_theme.dart';

// Access colors:
AppTheme.primaryColor         // #6366F1 (Indigo)
AppTheme.dangerColor          // #EF4444 (Red)
AppTheme.warningColor         // #FBBf24 (Amber)

// In main.dart, import screens:
import 'package:my_app/presentation/screens/index.dart';

// In main.dart, import widgets:
import 'package:my_app/presentation/widgets/index.dart';
```

## Data Flow (Mock Implementation)

```
User Taps Scan
    ↓
ScanningScreen shows camera frame
    ↓
User taps capture button
    ↓
App simulates 3-second processing
    ↓
Models analyze medication text
    ↓
ResultsScreen displays analysis:
  - Medication name, dosage, frequency
  - Instructions
  - Warnings (if any)
  - Allergy check (user allergies list)
    ↓
User taps Save
    ↓
Medication added to history (in-memory list)
    ↓
HomeScreen shows updated recent scans
```

## Screen Transitions

| From | To | Method | Animation |
|------|----|---------| ----------|
| HomeScreen | ScanningScreen | `setState` | Slide up |
| HomeScreen | HistoryScreen | `setState` | Slide up |
| HomeScreen | UserProfileScreen | `setState` | Slide up |
| ScanningScreen | Processing | `setState` | Fade |
| Processing | ResultsScreen | `setState` | Fade + Slide |
| ResultsScreen | HomeScreen | Button tap | Pop |
| HistoryScreen | HomeScreen | Back button | Pop |
| UserProfileScreen | HomeScreen | Back button | Pop |

## Color Usage by Screen

### HomeScreen
- Primary: Indigo (gradient card, icons)
- Secondary: Purple (gradient accent)
- Neutral: Grey (text, borders)
- Success: Green (safe indicators)
- Danger: Red (allergy badges)

### ScanningScreen
- Primary: Indigo (scan frame, button)
- Accent: Orange (scanning line)
- Neutral: Black (camera background)
- White: Text overlay

### ResultsScreen
- Primary: Indigo (info cards)
- Danger: Red (allergy alerts)
- Warning: Amber (caution warnings)
- Neutral: Grey (secondary text)
- Success: Green (status indicators)

### HistoryScreen
- Primary: Indigo (filter buttons)
- Danger: Red (allergy cards)
- Neutral: Grey (borders, text)

### UserProfileScreen
- Primary: Indigo (header gradient)
- Secondary: Purple (header gradient)
- Danger: Red (allergy badges)
- Neutral: Grey (secondary text)

---

## Component Reusability

| Component | Used In | Count |
|-----------|---------|-------|
| WarningCard | ResultsScreen | 1+ |
| MedicationCard | HistoryScreen | Multiple |
| AIProcessingCard | Processing view | 1 |
| ActionButton | ResultsScreen, UserProfile | 2+ |
| LoadingShimmer | Ready for history skeleton | 0 (framework) |

## Animation Controllers

| Animation | Location | Type | Duration |
|-----------|----------|------|----------|
| Scan frame pulse | ScanningScreen | CustomPaint | 2s loop |
| Scan line | ScanningScreen | Linear progress | 2s loop |
| Processing waves | AIProcessingCard | Opacity + scale | 1.5s loop |
| Pulsing dots | AIProcessingCard | Scale | 1.5s loop |
| Results entry | ResultsScreen | Slide + fade | 600ms once |

---

## Responsive Design Breakpoints

All screens use SafeArea and responsive Column/Row layouts:

- **Mobile (320-480px)**: Single column, full-width buttons
- **Tablet (600+px)**: 2-column layouts ready
- **Notches**: Handled by SafeArea
- **Orientation**: Portrait optimized (landscape ready)

## Testing Points

✅ **HomeScreen**: 
- Stats display correctly
- Navigation buttons work
- Recent items appear

✅ **ScanningScreen**:
- Frame animation runs
- Capture button responds
- Close button works

✅ **ResultsScreen**:
- Medication info displays
- Warnings appear conditionally
- Save/Discard buttons work
- Entry animation plays

✅ **HistoryScreen**:
- List displays items
- Filters switch views
- Empty state shows

✅ **UserProfileScreen**:
- Name edit mode toggles
- Allergies add/remove work
- Stats update

---

**Created**: 2026-03-10  
**Total Screens**: 5  
**Total Widgets**: 7+ components  
**Test Coverage**: Framework included  
**Status**: ✅ Ready for integration
