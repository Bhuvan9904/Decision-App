<div align="center">

# Decision App

A simple, beautiful Flutter app that helps you compare options and make better decisions. Track history, tweak inputs, and visualize outcomes with clean charts.

![Launch](assets/images/launch.gif)

</div>

---

## Features

- **Onboarding flow**: Friendly introduction for first-time users.
- **Option comparison**: Input multiple choices with weights and scores.
- **Instant results**: See the best pick with a clear breakdown.
- **History tracking**: Review previous decisions anytime.
- **Light/Dark theme**: Respects your theme preference.
- **Share results**: Easily share outcomes with others.
- **SIP bar chart widget**: Visualize comparisons with an intuitive bar chart.

<div align="center">

![Compare](assets/images/compare.gif)

</div>

## Tech Stack

- **Framework**: Flutter (Dart)
- **State**: `ChangeNotifier`/`Provider`
- **Local storage**: `shared_preferences`
- **Sharing**: `share_plus`
- **Routing/UI**: Flutter `Navigator` and Material widgets

## Project Structure

```text
lib/
  main.dart
  providers/
    history_provider.dart
    theme_provider.dart
  screens/
    home_screen.dart
    input_screen.dart
    result_screen.dart
    on_boarding_screen.dart
    settings_screen.dart
    nav_screen.dart
    splash_screen.dart
    info_screen.dart
  utils/
    calculator_utils.dart
    decision_utils.dart
  widgets/
    sip_bar_chart.dart
assets/
  images/
    launch.gif
    compare.gif
    money_growth.gif
```

## Getting Started

Prerequisites:
- Flutter SDK installed (`flutter --version`)
- Android Studio or Xcode set up for running on device/emulator

1) Clone the repository
```bash
git clone https://github.com/Bhuvan9904/Decision-App.git
cd Decision-App
```

2) Install dependencies
```bash
flutter pub get
```

3) Run the app
```bash
flutter run
```

4) Build release APK (Android)
```bash
flutter build apk --release
```

## Configuration

- App icons and splash are already configured for each platform under `android/`, `ios/`, `macos/`, and `web/`.
- To change theme defaults, see `lib/providers/theme_provider.dart`.
- To adjust decision logic, see `lib/utils/decision_utils.dart` and `lib/utils/calculator_utils.dart`.

## Screenshots / Visuals

<div align="center">

![Growth](assets/images/money_growth.gif)

</div>

## Contributing

Contributions are welcome! If you find a bug or have an idea:
- Open an issue with details and reproduction steps
- Or fork, create a feature branch, and open a PR

## License

This project currently has no declared license. If you plan to reuse code, consider adding a license (e.g., MIT) to the repository.

## Acknowledgements

- Built with Flutter ❤️
- Uses `provider`, `shared_preferences`, and `share_plus` packages

