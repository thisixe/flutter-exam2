# AI Personal Med-Assistant ⚕️🤖

A Flutter-based smart application designed to scan, analyze, and manage medication labels using on-device ML and Generative AI.

## Features ✨
- **Medication Label Scanning**: Uses Google ML Kit for fast and accurate on-device Optical Character Recognition (OCR).
- **AI Analysis**: Integrates with Google Generative AI (Gemini) to process scanned text, extracting crucial information such as medication name, dosage, instructions, and warnings.
- **Medication History**: Tracks previously scanned and analyzed medications.
- **Notification Reminders**: Set customizable reminders for your medications.
- **Offline Storage**: Uses SQLite (via Drift) and Hive for secure, local data persistence.

## Architecture 🏛️
This project follows **Clean Architecture** principles to separate concerns, making the codebase scalable, maintainable, and testable.
- `core/` - Core utilities, constants, theme, and failure handlers.
- `presentation/` - UI layer consisting of screens, widgets, and BLoC state management.
- `domain/` - Business logic including entities, repository interfaces, and use cases.
- `data/` - Implementation of repositories, DTO models, data sources (local / remote).

## Tech Stack 🛠️
- **Framework**: Flutter (`^3.10.0`)
- **State Management**: `flutter_bloc`
- **Dependency Injection**: `get_it`
- **Navigation**: `auto_route`
- **Machine Learning**: `google_mlkit_text_recognition`
- **AI Integration**: `google_generative_ai`
- **Local Database**: `drift` (SQLite), `hive_flutter`, `shared_preferences`
- **Networking**: `dio`

## Getting Started 🚀

### Prerequisites
- Flutter SDK (version ^3.10.0 or higher)
- Android Studio / Xcode
- API Key for Google Generative AI (Gemini)

### Installation
1. Clone the repository:
   ```bash
   git clone <repository-url>
   ```
2. Navigate to the project directory:
   ```bash
   cd my_app
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Code Generation (for AutoRoute, Drift, etc.):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
5. Environment Variables:
   Create a `.env` file in the root directory and add your API Keys:
   ```env
   GEMINI_API_KEY=your_api_key_here
   ```
6. Run the app:
   ```bash
   flutter run
   ```

## Development & Testing 🧪
- The project is configured with `flutter_lints` for code quality.
- Run tests using:
  ```bash
  flutter test
  ```
