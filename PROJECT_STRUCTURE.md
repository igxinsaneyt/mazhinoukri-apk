# Project Structure

```
lib/
├── config/                          # App configuration
│   ├── app_config.dart             # Main config (URL, colors, AdMob IDs)
│   └── theme.dart                  # Theme configuration (light/dark)
│
├── core/                           # Core utilities (if needed)
│
├── data/                           # Data layer
│   ├── api/                        # API services
│   │   └── wordpress_api.dart      # WordPress REST API client
│   │
│   ├── models/                     # Data models
│   │   ├── post_model.dart         # Post model
│   │   └── category_model.dart     # Category model
│   │
│   ├── providers/                  # State management (Provider)
│   │   ├── post_provider.dart      # Post state management
│   │   ├── category_provider.dart  # Category state management
│   │   └── theme_provider.dart     # Theme state management
│   │
│   └── services/                   # Services
│       ├── cache_service.dart      # Local caching (Hive)
│       ├── notification_service.dart # Firebase notifications
│       ├── admob_service.dart      # AdMob integration
│       └── connectivity_service.dart # Network connectivity
│
├── presentation/                   # UI layer
│   ├── screens/                    # App screens
│   │   ├── splash_screen.dart      # Splash/launch screen
│   │   ├── main_screen.dart        # Bottom nav container
│   │   ├── home_screen.dart        # Home feed
│   │   ├── category_screen.dart    # Category posts
│   │   ├── categories_list_screen.dart # All categories
│   │   ├── post_detail_screen.dart # Post details
│   │   ├── search_screen.dart      # Search posts
│   │   ├── bookmarks_screen.dart   # Saved posts
│   │   └── settings_screen.dart    # Settings
│   │
│   └── widgets/                    # Reusable widgets
│       ├── post_card.dart          # Post card widget
│       ├── featured_slider.dart    # Featured posts slider
│       ├── category_chips.dart     # Category chips
│       ├── related_posts.dart      # Related posts widget
│       └── shimmer_loading.dart    # Loading skeleton
│
└── main.dart                       # App entry point

android/
├── app/
│   ├── src/
│   │   └── main/
│   │       ├── kotlin/             # Kotlin code
│   │       ├── res/                # Resources
│   │       └── AndroidManifest.xml # Android manifest
│   ├── build.gradle                # App-level Gradle
│   └── proguard-rules.pro          # ProGuard rules
├── build.gradle                    # Project-level Gradle
└── settings.gradle                 # Gradle settings

assets/
├── images/                         # Image assets
├── icons/                          # Icon assets
└── logo/                           # Logo assets
```

## Key Files Explained

### Configuration
- **app_config.dart**: Central configuration for URLs, colors, AdMob IDs
- **theme.dart**: Material 3 theme definitions for light/dark modes

### Data Layer
- **wordpress_api.dart**: Handles all WordPress REST API calls
- **post_model.dart**: Post data structure
- **category_model.dart**: Category data structure
- **Providers**: State management using Provider pattern
- **Services**: Background services (caching, notifications, ads)

### Presentation Layer
- **Screens**: Full-page views
- **Widgets**: Reusable UI components

### Android
- **build.gradle**: Dependencies and build configuration
- **AndroidManifest.xml**: App permissions and metadata
- **MainActivity.kt**: Entry point for Android app

## Data Flow

```
WordPress API → API Service → Provider → UI Screen → Widget
                     ↓
                Cache Service (Hive)
```

## State Management

Uses **Provider** pattern:
1. User action in UI
2. UI calls Provider method
3. Provider fetches from API or Cache
4. Provider updates state
5. UI rebuilds with new data

## Caching Strategy

- Posts cached for 24 hours (configurable)
- Offline-first: Show cached data immediately
- Background sync: Update cache silently
- Bookmarks stored permanently

## Navigation Flow

```
Splash Screen
    ↓
Main Screen (Bottom Nav)
    ├── Home Screen
    │   └── Post Detail
    ├── Category Screen
    │   └── Post Detail
    ├── Bookmarks Screen
    │   └── Post Detail
    └── Settings Screen
```

## Ad Integration Points

1. **Home Screen**: Banner ad after category chips
2. **Post Detail**: Banner ad in content
3. **After N Posts**: Interstitial ad (configurable)
4. **App Launch**: App open ad
5. **Post Lists**: Native ads (future feature)

## Notification Flow

```
WordPress Publish
    ↓
Firebase Function/Backend Script
    ↓
Firebase Cloud Messaging
    ↓
App Receives Notification
    ↓
User Taps → Navigate to Post
```
