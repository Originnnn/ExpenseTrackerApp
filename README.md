# Expense Tracker App

A Flutter application for tracking personal expenses with local storage and interactive charts.

## Features

- ✅ Add, view, and delete expenses
- ✅ Local data storage using Hive
- ✅ Interactive expense charts (last 7 days)
- ✅ Dark/Light theme support
- ✅ Responsive UI with Material Design 3
- ✅ Sample data for demonstration

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)

### Installation

1. Clone or download the project
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Run `flutter pub run build_runner build` to generate Hive adapters
5. Run `flutter run` to start the app

### Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   ├── expense.dart          # Expense model with Hive annotations
│   └── expense.g.dart        # Generated Hive adapter
├── providers/
│   └── expense_provider.dart # State management with Provider
├── screens/
│   ├── home_screen.dart      # Main screen with list and chart
│   └── add_expense_screen.dart # Add new expense form
└── services/
    └── hive_service.dart     # Local storage service
```

## Usage

1. **View Expenses**: The home screen displays a list of all expenses and a chart showing spending over the last 7 days.

2. **Add Expense**: Tap the floating action button (+) to add a new expense. Fill in the name, amount, and select a date.

3. **Delete Expense**: Long press on any expense in the list to delete it.

4. **Theme**: The app automatically switches between light and dark themes based on your system settings.

## Dependencies

- `hive`: Local database for data persistence
- `hive_flutter`: Flutter integration for Hive
- `fl_chart`: Interactive charts for expense visualization
- `provider`: State management
- `intl`: Date formatting
- `path_provider`: Access to device file system
- `uuid`: Generate unique IDs for expenses

## Sample Data

The app includes sample expenses when first launched to demonstrate functionality. You can delete these and add your own expenses.

## Building for Production

To build for Android:
```bash
flutter build apk --release
```

To build for iOS:
```bash
flutter build ios --release
```

## Contributing

Feel free to submit issues and enhancement requests!