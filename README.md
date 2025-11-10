# Brita Farm Management App 🌾

A comprehensive mobile agriculture management platform built with Flutter that empowers farmers to track, plan, and manage their farm operations including crops, livestock, weather, finances, and educational content.

## Features

### 🎯 Onboarding Experience
- Beautiful farmer illustration with welcoming message
- Clean, modern design
- Smooth transition to authentication

### 🔐 Authentication System
- User-friendly sign in and sign up
- Secure password management
- Welcome messages for new and returning users
- Profile creation and management

### 🏠 Home Dashboard
- Overview of farm performance
- Real-time weather updates with beautiful UI
- Quick action buttons (Resources, Farm Records, Farm Details, Tasks)
- Customizable action cards
- Farm statistics and insights


### 🌤️ Weather Integration
- Real-time weather data with OpenWeatherMap API
- Current temperature, humidity, wind speed
- Weather condition display with icons
- Location-based weather (Nairobi by default)
- Beautiful gradient weather cards

### 💰 Finances Screen
- Track farm income and expenses
- Monthly budget management
- Financial analytics and insights
- Activity tracking

### 🌾 Fields Management
- Manage multiple farm fields
- Track field information and crops
- Field-specific data and analytics
- Visual field cards

### 📖 Journal
- Daily farm journal with date navigation
- Track happiness, health, energy, and creativity levels (interactive 5-dot rating)
- Habit tracking with checkboxes
- Sections for:
  - Feedback
  - Today's Intention
  - To-Do List
  - I'm Grateful For
  - Accomplishments
  - Difficulties
  - Progress
  - Action Plan
  - Summary
- Year and month navigation

### ✅ Task Management
- Interactive calendar view for planning farm activities
- Add, edit, and delete tasks
- Task categories and priorities
- Mark completed tasks
- Task history tracking

### 📚 Educational Content
- Farming best practices and tutorials
- Three categories: Videos, Books & Guides, Articles & Research
- 4 items per category on home screen
- "See More" functionality to view all content
- Click to open videos/articles in external browser
- Topics include:
  - Livestock management (Poultry, Dairy Cattle)
  - Crop farming (Maize, Greenhouse)
  - Machinery (Tractors, Drip Irrigation)
  - Climate-smart agriculture

### 📊 Farm Records
- Comprehensive record keeping
- Track farm activities and transactions
- Historical data and analytics
- Detailed record views

### 🎯 Resources Management
- Manage farm resources and inventory
- Track availability and usage
- Resource categorization
- Visual resource cards

### 👤 Profile Management
- View and edit profile information
- Update full name, email, and phone number
- Change password securely
- Upload profile photo
- Profile information syncs across the app

### ⚙️ Settings & Subscriptions
- **Manage Profile**: Edit personal information and change password
- **Manage Subscriptions**: Monthly premium subscription (KES 500/month)
- M-PESA payment integration
- Subscription status tracking

## Design Features


- **Modern UI**: Clean, intuitive design with Material Design 3
- **Natural Accents**: Green tones for agricultural context
- **Responsive Design**: Optimized for mobile devices
- **Smooth Animations**: Enhanced user experience
- **Consistent Styling**: Unified design language

## Tech Stack

- **Frontend**: Flutter 3.32.6
- **Dart**: 3.8.1
- **State Management**: Provider
- **UI Components**: Material Design 3
- **Typography**: Google Fonts (Inter)
- **Charts**: FL Chart
- **Calendar**: Table Calendar
- **Local Storage**: Shared Preferences
- **Image Handling**: Image Picker
- **File Handling**: File Picker
- **HTTP**: For API calls
- **URL Launcher**: For opening external links
- **Environment Variables**: flutter_dotenv

## Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/i-wangila/Agriculture-Data-App.git
   cd Farm-Management-App
   ```

2. Create a `.env` file in the root directory:
   ```env
   WEATHER_API_KEY=your_openweathermap_api_key_here
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## Project Structure

```text
lib/
├── main.dart                 # App entry point
├── theme/
│   └── app_theme.dart       # Light & dark themes
├── config/
│   └── api_config.dart      # API configuration
├── providers/
│   ├── app_state.dart       # App state & theme management
│   ├── auth_provider.dart   # Authentication
│   ├── activity_provider.dart
│   ├── task_provider.dart
│   ├── farm_records_provider.dart
│   ├── resources_provider.dart
│   └── field_content_provider.dart
├── screens/
│   ├── main_navigation.dart # Bottom navigation (Home, Finances, Fields, Journal)
│   ├── onboarding/
│   │   └── onboarding_screen.dart
│   ├── auth/
│   │   └── auth_screen.dart
│   ├── home/
│   │   └── home_screen.dart # Dashboard with weather & quick actions
│   ├── activity/
│   │   ├── enhanced_activity_screen.dart # Finances screen
│   │   └── monthly_budget_screen.dart
│   ├── fields/
│   │   ├── fields_screen.dart
│   │   └── edit_field_card_dialog.dart
│   ├── journal/
│   │   └── journal_screen.dart # Daily journal with interactive trackers
│   ├── tasks/
│   │   └── farm_tasks_screen.dart
│   ├── resources/
│   │   └── enhanced_resources_screen.dart
│   ├── records/
│   │   ├── farm_records_screen.dart
│   │   └── record_detail_screen.dart
│   ├── profile/
│   │   └── user_profile_screen.dart
│   ├── settings/
│   │   ├── settings_screen.dart
│   │   ├── manage_profile_screen.dart
│   │   └── manage_subscriptions_screen.dart
│   └── farm/
│       └── farm_details_screen.dart
├── widgets/
│   ├── crops_widget.dart
│   ├── animals_widget.dart
│   ├── poultry_widget.dart
│   ├── weather_widget.dart # Real-time weather display
│   ├── educational_content_widget.dart # Videos, books, articles
│   └── journal_card_widget.dart
├── models/
│   ├── auth_models.dart
│   ├── educational_content_model.dart
│   ├── farm_record_models.dart
│   ├── field_content_models.dart
│   ├── weather_model.dart
│   ├── journal_entry_model.dart
│   └── journal_card_model.dart
├── services/
│   ├── auth_service.dart
│   ├── weather_service.dart # OpenWeatherMap integration
│   └── mpesa_service.dart
├── data/
│   └── educational_content_data.dart # Educational resources
└── utils/
    ├── currency_formatter.dart
    ├── responsive_utils.dart
    └── validation_utils.dart
```

## Key Features Implementation


### Interactive Journal Trackers
- Tap dots to rate your daily status (1-5 levels)
- Four trackers: Happiness, Health, Energy, Creativity
- Visual feedback with colored dots
- Tap same level to reset to 0

### Weather Integration
- Real-time weather from OpenWeatherMap API
- Displays current conditions, temperature, humidity, wind
- Compact widget on home screen
- Location: Nairobi, Kenya

### Educational Content
- Videos with YouTube links
- Articles with external URLs
- Books with in-app content
- Click to open in external browser
- "See More" to view all content in each category

### Subscription System
- Monthly premium plan (KES 500)
- M-PESA payment integration
- Subscription status tracking
- Access to premium features

## Environment Variables

Create a `.env` file with:

```env
WEATHER_API_KEY=your_openweathermap_api_key
```

Get your API key from: https://openweathermap.org/api

## Navigation Structure

**Bottom Navigation Bar:**
1. **Home** - Dashboard with weather and quick actions
2. **Finances** - Financial tracking and budgeting
3. **Fields** - Farm field management
4. **Journal** - Daily farm journal

## Future Enhancements

- [ ] Push notifications (Firebase)
- [ ] Data analytics and reporting
- [ ] Offline data synchronization
- [ ] Multi-language support (English & Swahili)
- [ ] AI-powered farming recommendations
- [ ] Cloud backup and sync
- [ ] Export data to PDF/Excel
- [ ] More educational content with real farming videos
- [ ] Community features for farmers
- [ ] Market price tracking

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License.

## Support

For support and questions:
- Create an issue in the repository
- Contact: [Your Contact Information]

## Acknowledgments

- Flutter team for the amazing framework
- OpenWeatherMap for weather data
- All contributors and testers
- Farmers who provided valuable feedback

---

Built with ❤️ for farmers everywhere 🌱
