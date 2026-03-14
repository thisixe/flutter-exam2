# Medication Scanner App - UI Architecture

## 📱 Overview

This is a production-ready Flutter UI architecture for a medication scanner app following **Clean Architecture** principles. The app helps users scan medication labels, detect allergies, and track medication history using AI.

## 🏗️ Folder Structure

```
lib/
├── presentation/
│   ├── theme/
│   │   └── app_theme.dart          # Global theme, colors, typography
│   ├── screens/
│   │   ├── home_screen.dart        # Home/Dashboard screen
│   │   ├── scanning_screen.dart    # Camera scanning with ML Kit visualization
│   │   ├── results_screen.dart     # Medication analysis results
│   │   ├── history_screen.dart     # Medication history with filtering
│   │   ├── user_profile_screen.dart # User profile & allergy management
│   │   └── index.dart              # Screens export
│   ├── widgets/
│   │   ├── warning_card.dart       # Reusable warning/alert card
│   │   ├── medication_card.dart    # Medication list item card
│   │   ├── processing_widgets.dart # AI processing animations
│   │   └── index.dart              # Widgets export
│   └── pages/                      # (Reserved for future route management)
├── main.dart                       # App entry point with navigation logic
```

## 🎨 UI Components

### 1. **AppTheme** ([app_theme.dart](lib/presentation/theme/app_theme.dart))
Global design system with:
- **Colors**: Primary (Indigo), Secondary (Purple), Accent (Orange), Status (Red/Green/Amber)
- **Typography**: Material 3 text styles
- **Components**: Button styling, input decoration, card theming

### 2. **Screens**

#### **HomeScreen** 
- Dashboard with quick stats (scans, allergies, tracked days)
- Main CTA card for scanning
- Recent medications list with quick access
- Navigation to history and profile

#### **ScanningScreen**
- Custom scan frame with animated corner detection
- Scanning line animation
- Camera capture button
- Processing state indicator

#### **ResultsScreen**
- Medication details (name, dosage, frequency)
- Allergen warnings with color coding (Danger/Warning/Info)
- Usage instructions
- Save/Discard actions
- Smooth fade & slide animations on entrance

#### **HistoryScreen**
- List of scanned medications
- Filter buttons (All, With Allergies, Safe)
- Delete functionality
- Empty state handling

#### **UserProfileScreen**
- User greeting with edit capability
- Allergy management with add/remove
- Quick stats (total scans, allergies count)
- Settings menu
- Inline allergy editing

### 3. **Widgets**

#### **WarningCard**
Reusable warning card with 3 levels:
- **Danger** (Red): Critical allergies
- **Warning** (Amber): Side effects
- **Info** (Blue): General information

#### **MedicationCard**
Compact medication list item with:
- Medication name & dosage
- Frequency & scan date
- Allergy indicator
- Delete option

#### **AIProcessingCard**
Animated processing screen with:
- Animated waves effect
- Brain icon
- Pulsing dots loader

#### **ActionButton & LoadingShimmer**
Utility components for consistent UX

## 🎬 Animation & Effects

- **Fade + Slide transitions** on screen enter (ResultsScreen)
- **Wave animations** during AI processing
- **Corner pulse** on scan frame
- **Shimmer loaders** for skeleton screens
- **Gradient backgrounds** for premium feel

## 🎨 Design Highlights

✅ **Material 3 compliant** with modern rounded corners (12px)  
✅ **Color-coded status** (danger/warning/success)  
✅ **Smooth transitions** between screens  
✅ **Responsive layouts** with SafeArea  
✅ **Accessibility-friendly** icons and labels  
✅ **Dark mode ready** (theme structure supports it)  

## 📋 User Flow

```
Home Screen
    ↓
    ├─→ Scan (Camera) → Processing → Results → Save/History
    ├─→ View History → Filter → View Results
    └─→ Profile → Manage Allergies
```

## 🚀 Getting Started

### Prerequisites
```bash
flutter --version  # 3.0+
```

### Run the App
```bash
cd d:\Flutter\my_app
flutter pub get
flutter run
```

### Demo Data
The app comes with sample medications in `AppNavigator` for testing:
- ✓ Aspirin (safe)
- ⚠️ Amoxicillin (allergy alert)
- ✓ Ibuprofen (safe)

## 📦 How to Integrate with Backend

### 1. **Replace Dummy Data**
In `main.dart`, replace `_medicationHistory` with real data from Isar/API

### 2. **Implement Navigation**
Current setup uses string-based screen names. For production, use:
```dart
- auto_route for declarative routing
- go_router for modern routing
```

### 3. **Connect BLoC/Cubit States**
Wrap screens with BLoC listeners:
```dart
case 'home':
  return BlocListener<MedicationCubit, MedicationState>(
    listener: (context, state) {
      // Handle state changes
    },
    child: HomeScreen(...),
  );
```

### 4. **Add ML Kit Integration**
In `ScanningScreen`:
```dart
final recognizedText = await textRecognizer.processImage(inputImage);
// Process with Gemini API
```

## 🧪 Testing

### Widget Tests
```bash
flutter test test/widget_test.dart
```

Example tests included for:
- WarningCard rendering
- MedicationCard display
- Filter button functionality

### Integration Tests
```bash
flutter test integration_test/app_test.dart
```

## 📚 Best Practices Implemented

✅ Separation of concerns (screens, widgets, theme)  
✅ Reusable widget components  
✅ Consistent spacing & sizing  
✅ Error handling with SnackBars  
✅ Proper state management structure  
✅ Null safety throughout  

## 🔮 Future Enhancements

- [ ] Dark theme implementation
- [ ] Animation library (Lottie) for processing
- [ ] Pagination for large medication lists
- [ ] Search functionality
- [ ] Export medication history as PDF
- [ ] Notification system for medication reminders
- [ ] Offline-first with Isar DB persistence

## 📞 Notes

- All screens are **stateful** for easy state management integration
- Animation controllers are properly disposed
- SafeArea handles notches and status bars
- Color scheme is accessible and WCAG compliant

---

**Status**: ✅ Production-ready UI framework  
**Last Updated**: 2026-03-10
