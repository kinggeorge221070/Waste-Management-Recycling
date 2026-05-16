# EcoWaste Manager

EcoWaste Manager is a Flutter mobile application for waste collection, recycling tracking, and pickup requests. The app includes modern Material UI, Firebase authentication, Hive local database storage, and a clean feature-driven architecture.

## Core Features

- Splash screen, login, registration, and dashboard flow
- Email/password authentication with Firebase Auth fallback
- Waste category selection: Plastic, Paper, Glass, Organic, Metal, Electronic Waste
- Pickup scheduling with address, city, date/time, and notes
- Local Hive database storage for requests, categories, and user preferences
- Location-based support for Ghana cities: Accra, Kumasi, Takoradi, Tamale
- Admin panel for request management and recycling statistics
- Bottom navigation with Home, Request Pickup, Recycling Guide, My Requests, and Profile tabs
- Recycling guide with category disposal instructions
- Responsive UI, form validation, loading indicators, and error handling

## Project Structure

- `lib/main.dart` – App entrypoint and provider setup
- `lib/screens/` – App screens and tab views
- `lib/models/` – Hive data models
- `lib/services/` – Firebase and authentication service code
- `lib/database/` – Hive initialization and seed data
- `lib/widgets/` – Reusable UI components
- `lib/providers/` – Application state management with Provider

## Launch Instructions

1. Open the project folder in Visual Studio Code.
2. Update `lib/firebase_options.dart` with your Firebase configuration values.
3. Place your custom icon at `assets/icon/app_icon.png`.
   - Recommended icon size: `1024x1024` PNG.
4. Run `flutter pub get` to install dependencies.
5. Run `flutter pub run flutter_launcher_icons` to generate the Android launcher icons.
6. Start a device or emulator.
7. Run the app with:
   - `flutter run`
   - or use the VS Code Run and Debug pane.

## Notes

- Firebase is optional; the app uses local Hive storage if Firebase is unavailable.
- For a fully working auth flow, configure a Firebase project and enable Email/Password authentication.
- The admin account is detected by email: `admin@ecowastemanager.com`.
