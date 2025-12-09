# Rythm - Habit Tracker App

A beautiful and intuitive habit tracking application built with Flutter. Track your daily habits, maintain streaks, and visualize your progress with elegant charts and analytics.

## Features

### 📱 Core Functionality
- **Habit Management**: Create, edit, and delete habits with custom icons and colors
- **Daily Dashboard**: View and complete your daily habits with streak tracking
- **Progress Tracking**: Visual progress bars and completion percentages
- **Calendar View**: Monthly calendar showing completed days with color-coded indicators
- **Analytics**: Detailed analytics with weekly progress charts and statistics

### 🎨 User Interface
- **Light & Dark Themes**: Seamless switching between light and dark modes
- **Custom Icons**: Choose from 10+ icons to represent your habits
- **Color Themes**: 4 beautiful color options for habit customization
- **Responsive Design**: Clean, modern UI that works across all devices

### 🔔 Notifications & Reminders
- **Daily Reminders**: Set custom reminder times for each habit
- **Push Notifications**: Get notified when it's time to complete your habits
- **Notification Deep-Linking**: Open habit details directly from notifications

### 📊 Analytics & Insights
- **Streak Tracking**: Monitor your best streaks and current progress
- **Completion Rate**: View monthly and weekly completion percentages
- **Progress Charts**: Beautiful line charts showing your habit trends
- **Statistics**: Track total habits and active habits count

### 💾 Offline Support
- **Offline Mode**: Continue tracking habits without internet connection
- **Local Storage**: All changes saved locally and synced when online
- **Offline Indicators**: Clear visual feedback when working offline

### 🗄️ Archive System
- **Archive Habits**: Move completed or inactive habits to archive
- **Restore Function**: Easily restore archived habits
- **Undo Actions**: Undo accidental archives with snackbar notifications

## Screens

### Main Screens
1. **Home Screen** - Today's habits with progress tracking
2. **Daily Dashboard** - Day streak counter and habit completion
3. **Create Habit** - Form to add new habits with customization
4. **Edit Habit** - Modify existing habit details
5. **Habit Detail** - View detailed habit information and progress

### Analytics & Calendar
6. **Calendar View** - Monthly calendar with completion tracking
7. **Analytics Screen** - Charts and statistics for habit performance
8. **Set Reminder** - Configure daily reminders for habits

### Settings & Management
9. **Habit Settings** - Edit, notifications, and delete options
10. **Archive Screen** - View and restore archived habits

### Offline & Notifications
11. **Offline Dashboard** - Continue tracking without internet
12. **Offline Interaction** - Local database saves with feedback
13. **Notification Detail** - Deep-linked habit view from notifications
14. **System Notification** - Lock screen notification display

## Tech Stack

- **Framework**: Flutter 3.10+
- **Language**: Dart
- **Charts**: fl_chart ^0.69.0
- **Date Formatting**: intl ^0.19.0

## Getting Started

### Prerequisites
- Flutter SDK (3.10.3 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- iOS development tools (for iOS builds)

### Installation

1. Clone the repository:
```bash
git clone https://github.com/madnansultandotme/rythm.git
cd rythm
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Build for Production

**Android:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── habit.dart                     # Habit data model
├── screens/
│   ├── home_screen.dart              # Main home screen
│   ├── daily_dashboard_screen.dart   # Daily dashboard with streaks
│   ├── create_habit_screen.dart      # Create new habit
│   ├── edit_habit_screen.dart        # Edit existing habit
│   ├── habit_detail_screen.dart      # Habit details and progress
│   ├── habit_calendar_screen.dart    # Monthly calendar view
│   ├── analytics_screen.dart         # Analytics and charts
│   ├── set_reminder_screen.dart      # Reminder configuration
│   ├── habit_settings_screen.dart    # Habit settings menu
│   ├── archive_screen.dart           # Archived habits
│   ├── offline_dashboard_screen.dart # Offline mode dashboard
│   ├── offline_interaction_screen.dart # Offline interactions
│   └── notification_detail_screen.dart # Notification deep-link
└── widgets/
    ├── habit_card.dart               # Habit list card widget
    ├── dashboard_habit_card.dart     # Dashboard habit card
    └── system_notification.dart      # Notification widget
```

## Features in Detail

### Habit Creation
- Enter habit name (required field)
- Select frequency: Daily, Weekly, or Monthly
- Choose from 10 custom icons
- Pick from 4 color themes
- Set optional daily reminders with time picker

### Progress Tracking
- Linear progress bars showing completion percentage
- Circular progress indicators for monthly completion
- Line charts with gradient fills for weekly trends
- Color-coded calendar days (green for complete, purple for partial)

### Streak System
- Day streak counter with fire icon
- Best streak tracking in analytics
- Streak preservation with daily completions
- Visual streak indicators on dashboard

### Offline Functionality
- Orange banner indicating offline status
- Local database storage for all changes
- Automatic sync when connection restored
- Toast notifications for offline saves

## Color Palette

- **Primary Purple**: #5B5FED
- **Success Green**: #4CAF50
- **Cyan**: #00BCD4
- **Amber**: #FFC107 / #D4A574
- **Orange**: #FFA726
- **Fire Orange**: #FF6B35

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Design inspiration from modern habit tracking apps
- fl_chart library for beautiful chart visualizations
- Flutter community for excellent documentation and support

## Contact

For questions or feedback, please open an issue on GitHub.

---

Built with ❤️ using Flutter
