# 📱 TYAMO - Together You And Me Online

<div align="center">
  <img src="assets/images/logos.jpg" alt="TYAMO Logo" width="200"/>
</div>

**TYAMO** is a comprehensive social connection and personal management application developed using Flutter framework with Firebase backend integration. This cross-platform mobile application serves as a unified platform for personal productivity, emotional wellness tracking, social connectivity, and multimedia management.

## 📋 Project Overview

TYAMO combines multiple essential functionalities into a single, cohesive mobile experience:

- **Personal Wellness Tracking**: Advanced mood monitoring system with historical analysis and statistical insights
- **Digital Organization Tools**: Integrated diary system and collaborative task management
- **Social Connectivity**: Real-time user status tracking, location sharing, and multimedia album management
- **Entertainment Features**: Music playlist curation, daily horoscope integration, and messaging system
- **Utility Functions**: Emergency contact management, activity logging, and device information tracking

The application follows modern mobile development principles with Material Design UI/UX guidelines, responsive layout architecture, and secure authentication protocols. Built with scalability in mind, TYAMO utilizes Firebase services for real-time data synchronization, user authentication, and cloud storage management.

## 🌟 Features

### 🔐 Authentication System
- **User Registration & Login**: Secure Firebase authentication
- **Password Recovery**: Easy password reset functionality
- **Profile Management**: Personalized user profiles with avatars

### 📊 Dashboard & User Tracking
- **Real-time User Status**: See if connected users are online/offline
- **Location Sharing**: View connected user locations with precise coordinates
- **Profile Integration**: Circular profile avatars with status indicators
- **Interactive Cards**: Tap to view detailed user information

### 🎭 Mood Tracking System
- **Daily Mood Logging**: Track your emotional state daily
- **Mood History**: View past mood entries and patterns
- **Mood Statistics**: Analyze mood trends over time
- **Visual Mood Interface**: Intuitive mood selection with emojis

### 📝 Personal Organization Tools

#### 📖 Digital Diary
- Write and save personal diary entries
- View all past entries in an organized card layout
- Express thoughts and document daily experiences

#### ✅ To-Do Lists
- Create shared task lists with connected users
- Add, edit, and delete tasks efficiently
- Track completed activities and progress
- Pre-loaded with sample tasks for better user experience

### 🎵 Additional Features
- **Playlist Management**: Create and share music playlists
- **Location Services**: Share and track user locations
- **Horoscope**: Daily horoscope readings and predictions
- **Notes System**: Send messages and notes to connected users
- **Emergency Features**: Quick access to emergency contacts
- **Activity Tracking**: Log and monitor shared activities

### 📱 Photo & Album Management
- **Photo Albums**: Create and organize shared photo collections
- **Image Upload**: Upload and share photos with connected users
- **Gallery View**: Browse and organize uploaded content
- **Profile Pictures**: Manage user profile images

### 🎨 User Interface
- **Material Design**: Beautiful, modern UI following Material Design principles
- **Responsive Layout**: Optimized for different screen sizes using ResponsiveSizer
- **Custom Animations**: Smooth page transitions and loading animations
- **Gradient Themes**: Beautiful purple and pink gradient themes
- **Interactive Elements**: Intuitive navigation with animated bottom bar

## 🛠 Tech Stack

### Frontend
- **Flutter**: Cross-platform mobile app development
- **Dart**: Programming language
- **Material Design**: UI/UX framework

### Backend & Services
- **Firebase Core**: Backend infrastructure
- **Firebase Auth**: User authentication
- **Cloud Firestore**: Real-time database
- **Firebase Storage**: File and image storage

### State Management
- **Provider**: State management solution for Flutter
- **ChangeNotifier**: Reactive programming pattern

### Key Dependencies
```yaml
dependencies:
  flutter: sdk: flutter
  firebase_core: ^3.15.1
  firebase_auth: ^5.6.2
  cloud_firestore: ^5.6.11
  firebase_storage: ^12.4.9
  provider: ^6.1.5
  responsive_sizer: ^3.3.1
  google_fonts: ^6.2.1
  page_transition: ^2.1.0
  animated_bottom_navigation_bar: ^1.4.0
  image_picker: ^1.1.2
  circular_profile_avatar: ^2.0.5
  awesome_dialog: ^3.2.1
  font_awesome_flutter: ^10.8.0
```

## 📱 Screenshots

The app includes various screens showcasing:
- Dashboard with friend status
- Authentication screens (login, register, forgot password)
- Mood tracking interface
- Diary and to-do list management
- Profile and settings screens
- Album and photo management

## 🚀 Installation

### Prerequisites
- Flutter SDK (^3.8.1)
- Dart SDK
- Android Studio / VS Code
- Firebase project setup

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/NaeemAkmal/TYAMO.git
   cd TYAMO
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Configuration**
   - Create a new Firebase project
   - Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Configure Firebase Authentication, Firestore, and Storage
   - Update `firebase_options.dart` with your configuration

4. **Run the application**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── Controller/
│   └── User Controller/
│       └── user_controller.dart          # User authentication logic
├── Interfaces/
│   └── Auth/
│       ├── login_services.dart           # Login API services
│       ├── register_services.dart        # Registration services
│       └── forgot_services.dart          # Password recovery
├── Model/
│   └── my_user.dart                      # User data model
├── Services/
│   └── user_database.dart                # Database operations
├── Views/
│   ├── Auth/
│   │   ├── splash.dart                   # Splash screen
│   │   ├── login.dart                    # Login screen
│   │   ├── register.dart                 # Registration screen
│   │   └── forgot_password.dart          # Password recovery
│   ├── HomePage/
│   │   └── dashboard.dart                # Main dashboard
│   ├── Drawer/
│   │   ├── profile_screen.dart           # User profile
│   │   ├── setting_screen.dart           # App settings
│   │   └── logout_screen.dart            # Logout functionality
│   └── Features/
│       └── gradient_button_container.dart # Custom UI components
├── Our features/
│   ├── diary_screen.dart                 # Digital diary
│   ├── to_do_list_screen.dart           # Task management
│   ├── mood_tabs.dart                    # Mood tracking
│   ├── playlist_screen.dart              # Music playlists
│   ├── location_screen.dart              # Location sharing
│   ├── horoscope.dart                    # Daily horoscope
│   ├── surprise_notes.dart               # Surprise messages
│   ├── emergency_screen.dart             # Emergency contacts
│   └── activity_screen.dart              # Activity logging
└── mood/
    ├── mood_today.dart                   # Daily mood entry
    ├── mood_history.dart                 # Mood history
    └── mood_stat.dart                    # Mood statistics
```

## 🔧 Configuration

### Firebase Setup
1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Authentication, Firestore Database, and Storage
3. Configure authentication providers (Email/Password)
4. Set up Firestore security rules
5. Download and add configuration files to your project

### App Configuration
- Update app name and package name in `pubspec.yaml`
- Configure app icons and splash screens
- Set up appropriate permissions for camera, storage, and location

## 🤝 Contributing

We welcome contributions to TYAMO! Here's how you can help:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Development Guidelines
- Follow Flutter/Dart best practices
- Write clear, commented code
- Test your features thoroughly
- Update documentation for new features

## 🏧 Architecture & Implementation

### Application Architecture
- **MVC Pattern**: Model-View-Controller architecture with clear separation of concerns
- **Provider Pattern**: State management using Provider for reactive programming
- **Firebase Integration**: Backend-as-a-Service (BaaS) for authentication, database, and storage
- **Responsive Design**: Adaptive UI components using ResponsiveSizer for different screen sizes

### Core Modules

#### Authentication Module (`lib/Controller/`, `lib/Interfaces/Auth/`)
- **UserController**: Manages user authentication state with ChangeNotifier
- **Firebase Auth Integration**: Secure login/registration with email/password
- **Auto-login**: Persistent session management with automatic user state detection
- **Password Recovery**: Email-based password reset functionality

#### Data Management (`lib/Services/`, `lib/Model/`)
- **UserDatabase Service**: Firestore operations for user data CRUD
- **MyUser Model**: User data model with profile information
- **Real-time Updates**: Live data synchronization across connected users

#### UI Components (`lib/Views/`)
- **Modular Screen Architecture**: Organized by feature-specific directories
- **Reusable Widgets**: Custom components for consistent UI/UX
- **Navigation System**: Drawer navigation with animated bottom bar
- **Material Design 3**: Modern UI components following Google's design guidelines

#### Feature Modules (`lib/Our features/`, `lib/mood/`)
- **Mood Tracking**: Three-tab system (Today, History, Statistics)
- **Task Management**: CRUD operations for shared to-do lists
- **Diary System**: Personal journaling with card-based display
- **Media Management**: Image picker integration with Firebase Storage
- **Location Services**: GPS tracking and sharing capabilities

### Technical Specifications

#### Performance Optimizations
- **Lazy Loading**: Efficient memory management for large datasets
- **Image Caching**: Optimized image loading with circular profile avatars
- **State Persistence**: Provider-based state management for app lifecycle
- **Responsive Layouts**: Adaptive UI for phones, tablets, and different orientations

#### Security Features
- **Firebase Security Rules**: Server-side data validation and access control
- **Authentication Tokens**: JWT-based secure API communication
- **Data Encryption**: Firebase built-in encryption for data at rest and in transit
- **Input Validation**: Client-side validation for all user inputs

#### Database Schema
- **Users Collection**: Profile data, authentication info, preferences
- **Moods Collection**: Daily mood entries with timestamps and metadata
- **Tasks Collection**: Shared to-do items with completion status
- **Diary Collection**: Personal journal entries with rich text support
- **Albums Collection**: Photo metadata with Firebase Storage references

## 📋 Roadmap

- [ ] Video calling integration
- [ ] Chat messaging system
- [ ] Calendar sync for shared events
- [ ] Weather integration for location features
- [ ] Push notifications for important events
- [ ] Dark mode support
- [ ] Multi-language support
- [ ] Voice notes feature
- [ ] Social games and challenges

## 🐛 Known Issues

- Location services require proper permissions setup
- Some images may not load properly without proper Firebase Storage configuration
- Mood statistics require multiple entries to display meaningful data

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👥 Authors

- **Naeem Akmal** - *Lead Developer* - [@naeemakmal](https://github.com/NaeemAkmal)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- All the open-source contributors whose packages made this project possible
- The Flutter community for continuous support and inspiration

## 📞 Support

For support, email naeemakmaltts15@gmail.com or create an issue in this repository.

---

<div align="center">
  <p>Made with ❤️ using Flutter & Firebase</p>
  <p>TYAMO - Connecting people through technology 📱</p>
</div>
