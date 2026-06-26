# Customization Guide

This guide explains how to customize the Mazhinoukri Jobs app for your own use.

## 1. Basic Configuration

### Change Website URL

Edit `lib/config/app_config.dart`:

```dart
static const String websiteUrl = 'https://your-website.com';
```

The app will automatically fetch posts from `your-website.com/wp-json/wp/v2/posts`.

### Change App Name

**Method 1: Config File**
```dart
// lib/config/app_config.dart
static const String appName = 'Your App Name';
static const String appTagline = 'Your Tagline';
```

**Method 2: Android Manifest**
```xml
<!-- android/app/src/main/AndroidManifest.xml -->
<application
    android:label="Your App Name"
    ...>
```

### Change Package Name

1. Update `android/app/build.gradle`:
```gradle
defaultConfig {
    applicationId "com.yourcompany.yourapp"
}
```

2. Rename folder structure:
```
android/app/src/main/kotlin/com/yourcompany/yourapp/MainActivity.kt
```

3. Update MainActivity.kt:
```kotlin
package com.yourcompany.yourapp
```

4. Update Firebase project with new package name

## 2. Color Customization

### Primary Colors

Edit `lib/config/app_config.dart`:

```dart
// Light Mode Colors
static const Color primaryColor = Color(0xFF1A237E);    // Deep Blue
static const Color accentColor = Color(0xFFFF6F00);     // Orange
static const Color secondaryColor = Color(0xFFFFC107);   // Yellow
static const Color backgroundColor = Color(0xFFF5F5F5);  // Light Gray
static const Color cardColor = Colors.white;

// Dark Mode Colors
static const Color darkBackgroundColor = Color(0xFF121212);
static const Color darkCardColor = Color(0xFF1E1E1E);
```

### Custom Color Palette

**Example 1: Green Theme (Government/Official)**
```dart
static const Color primaryColor = Color(0xFF1B5E20);    // Dark Green
static const Color accentColor = Color(0xFFFFC107);     // Amber
static const Color secondaryColor = Color(0xFF4CAF50);   // Green
```

**Example 2: Red Theme (Alert/Important)**
```dart
static const Color primaryColor = Color(0xFFC62828);    // Red
static const Color accentColor = Color(0xFFFFA000);     // Amber
static const Color secondaryColor = Color(0xFFEF5350);   // Light Red
```

**Example 3: Professional Blue-Gray**
```dart
static const Color primaryColor = Color(0xFF455A64);    // Blue Gray
static const Color accentColor = Color(0xFFFF5722);     // Deep Orange
static const Color secondaryColor = Color(0xFF607D8B);   // Blue Gray Light
```

## 3. Typography

The app uses Google Fonts. Change fonts in `lib/config/theme.dart`:

```dart
// Change from Poppins to another font
textTheme: GoogleFonts.robotoTextTheme().copyWith(
  displayLarge: GoogleFonts.roboto(
    fontSize: 32,
    fontWeight: FontWeight.bold,
  ),
  // ... other text styles
)
```

Popular font combinations:
- **Modern**: Montserrat (headings) + Open Sans (body)
- **Professional**: Raleway (headings) + Lato (body)
- **Clean**: Inter (headings) + Roboto (body)

## 4. App Icon

### Using Android Studio:
1. Right-click `android/app/src/main/res`
2. New > Image Asset
3. Select icon type: Launcher Icons
4. Choose image
5. Generate all sizes

### Manual Method:
1. Create icons for all sizes:
   - mdpi: 48x48
   - hdpi: 72x72
   - xhdpi: 96x96
   - xxhdpi: 144x144
   - xxxhdpi: 192x192

2. Replace files in:
   ```
   android/app/src/main/res/mipmap-[density]/ic_launcher.png
   ```

### Online Tools:
- [AppIcon.co](https://appicon.co/)
- [MakeAppIcon](https://makeappicon.com/)

## 5. Splash Screen

### Change Splash Color

Edit `android/app/src/main/res/values/colors.xml`:
```xml
<color name="splash_color">#1A237E</color>
```

### Change Splash Logo

Replace logo in `android/app/src/main/res/drawable/launch_background.xml` or use your custom splash screen.

### Animated Splash (Code-based)

The splash screen is in `lib/presentation/screens/splash_screen.dart`. Customize:

```dart
// Change duration
Future.delayed(const Duration(seconds: 3), () {
  // Navigate to main screen
});

// Change animation
_animationController = AnimationController(
  vsync: this,
  duration: const Duration(milliseconds: 1500),
);
```

## 6. Bottom Navigation

Customize tabs in `lib/presentation/screens/main_screen.dart`:

```dart
// Change icons
BottomNavigationBarItem(
  icon: Icon(Icons.your_icon),
  label: 'Your Label',
),

// Change screens
final List<Widget> _screens = [
  const HomeScreen(),
  const YourCustomScreen(),
  // ...
];
```

## 7. Content Categories

The app automatically fetches categories from WordPress, but you can customize the bottom nav categories:

```dart
// lib/presentation/screens/main_screen.dart
CategoryScreen(categoryId: 0, categoryName: 'Latest Jobs'),
CategoryScreen(categoryId: 0, categoryName: 'Admit Card'),
CategoryScreen(categoryId: 0, categoryName: 'Results'),
```

To link specific WordPress categories, find their IDs in WordPress admin and update:

```dart
CategoryScreen(categoryId: 123, categoryName: 'Your Category'),
```

## 8. Ad Placement

Customize ad frequency in `lib/config/app_config.dart`:

```dart
// Show interstitial after every X posts
static const int showInterstitialAfterPosts = 5;

// Show native ad after every X posts in list
static const int nativeAdPosition = 4;

// Enable/disable ads on specific screens
static const bool showBannerOnHome = true;
static const bool showBannerOnArticle = true;
static const bool showNativeAdsInList = true;
```

## 9. Post Display

### Featured Posts Count

Edit `lib/presentation/screens/home_screen.dart`:

```dart
// Change from 5 to any number
if (provider.posts.length >= 5)
  FeaturedSlider(posts: provider.posts.take(5).toList()),
```

### Posts Per Page

Edit `lib/config/app_config.dart`:

```dart
static const int postsPerPage = 10;  // Change to 15, 20, etc.
```

### Category Chips Count

Edit `lib/presentation/widgets/category_chips.dart`:

```dart
// Show top 8 categories
final topCategories = provider.categories.take(8).toList();
```

## 10. Contact Information

Edit `lib/config/app_config.dart`:

```dart
static const String contactEmail = 'your-email@example.com';
static const String privacyPolicyUrl = '$websiteUrl/privacy-policy';
static const String termsUrl = '$websiteUrl/terms';
```

## 11. Feature Flags

Enable/disable features in `lib/config/app_config.dart`:

```dart
static const bool enableNotifications = true;
static const bool enableAdMob = true;
static const bool enableOfflineMode = true;
static const bool enableBookmarks = true;
static const bool enableShare = true;
```

## 12. Cache Settings

Adjust cache duration:

```dart
static const int cacheExpiryHours = 24;  // Cache expires after 24 hours
```

## 13. UI Settings

Customize borders and spacing:

```dart
static const double borderRadius = 12.0;    // Card corner radius
static const double cardElevation = 2.0;    // Card shadow depth
static const double padding = 16.0;         // Default padding
static const double smallPadding = 8.0;     // Small padding
```

## 14. WordPress API Customization

If your WordPress uses custom endpoints or requires authentication:

Edit `lib/data/api/wordpress_api.dart`:

```dart
// Add authentication
final response = await _client.get(
  uri,
  headers: {
    'Accept': 'application/json',
    'Authorization': 'Bearer YOUR_TOKEN',  // Add if needed
  },
);

// Use custom post types
static const String customPostEndpoint = '$apiBaseUrl/custom-post-type';
```

## 15. Search Configuration

Customize search behavior in `lib/data/api/wordpress_api.dart`:

```dart
// Search specific fields
'search': query,
'search_columns': 'post_title,post_content',  // Add if supported
```

## Quick Customization Checklist

- [ ] Update website URL
- [ ] Change app name and tagline
- [ ] Customize colors
- [ ] Replace app icon
- [ ] Update splash screen
- [ ] Configure Firebase
- [ ] Set up AdMob
- [ ] Update contact email
- [ ] Test all features
- [ ] Build and deploy

## Advanced Customization

For advanced changes:
1. Modify API endpoints in `lib/data/api/`
2. Add new screens in `lib/presentation/screens/`
3. Create custom widgets in `lib/presentation/widgets/`
4. Update state management in `lib/data/providers/`

## Need Help?

- Review code comments
- Check Flutter documentation
- Refer to package documentation
- Contact: support@mazhinoukri.in
