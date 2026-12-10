# BMI Calculator

A clean, responsive Flutter BMI (Body Mass Index) Calculator app built with custom reusable UI widgets, smooth dark-themed page transitions, and `flutter_screenutil` for adaptive sizing across devices.

## Screenshots
- HOME SCREEN
<!-- Add your screenshot of the Home & Result screens below -->
- <img width="365" height="785" alt="image" src="https://github.com/user-attachments/assets/e72f006a-6d2c-4b57-af81-5fe8157a5ca9" />

- RESULT SCREEN
- <img width="364" height="788" alt="image copy" src="https://github.com/user-attachments/assets/52e44c69-ae1d-4bb1-8855-fe0eb2bf8627" />



## Features

- **Gender Selection**: Interactive Male / Female cards with a white selection border.
- **Height Slider**: Smooth slider (`100 cm` – `220 cm`) with real-time height updates.
- **Weight & Age Counters**: Custom circular `+` / `-` buttons with quick state updates.
- **BMI Calculation & Categories**: Calculates `BMI = weight (kg) / (height (m))²` and classifies results into **Underweight**, **Normal**, **Overweight**, or **Obese** with tailored feedback.
- **Smooth Page Transitions**: Custom `AppPageRoute` slide + fade transition with a dark theme backdrop (no white flash between screens).
- **Responsive Layout**: Built with `flutter_screenutil`, `IntrinsicHeight`, `FittedBox`, and scrollable containers to prevent overflow on different screen sizes.

## Project Structure

```text
lib/
├── main.dart
├── Core/
│   ├── app_color.dart
│   ├── app_page_route.dart
│   └── app_text_style.dart
└── Feature/
    └── Home/
        ├── view/
        │   ├── home.dart
        │   ├── result_screen.dart
        │   └── coustom/
        │       ├── body.dart
        │       └── body_sec_screen.dart
        └── widget/
            ├── custom_app_bar.dart
            ├── custom_bottom_button.dart
            ├── inc_count.dart
            └── item_card.dart
```

## Tech Stack

- **Flutter** & **Dart**
- **flutter_screenutil** (`^5.9.3`)
- **Custom Inter Font** (`assets/fonts/`)

## Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```
2. **Run the app:**
   ```bash
   flutter run
   ```
