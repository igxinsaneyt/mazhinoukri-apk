# Frequently Asked Questions (FAQ)

## General Questions

### Q: Do I need to modify my WordPress site?
**A:** No! The app works with standard WordPress REST API. No plugins or modifications required (except for push notifications - see below).

### Q: Will the app work with any WordPress site?
**A:** Yes, as long as the WordPress REST API is enabled (it's enabled by default in WordPress 4.7+).

### Q: Can I use this for non-job related websites?
**A:** Absolutely! Just change the app name, colors, and category names. It works for any WordPress blog/news site.

### Q: Is Flutter installed required to run the app?
**A:** Yes, to build and modify the app. But end users don't need Flutter - they just install the APK.

## Technical Questions

### Q: How do posts automatically appear in the app?
**A:** The app fetches posts from your WordPress REST API endpoint (`your-site.com/wp-json/wp/v2/posts`). When you publish a new post, it's immediately available via the API.

### Q: How often does the app check for new posts?
**A:** 
- On app launch
- When user pulls to refresh
- When cache expires (24 hours by default)
- Cached data shown immediately for speed

### Q: Can users read posts offline?
**A:** Yes! Posts are cached locally for 24 hours. Users can read previously loaded content without internet.

### Q: How many posts load at once?
**A:** 10 posts per page by default (configurable in `app_config.dart`). More load automatically as user scrolls (infinite scroll).

## Push Notifications

### Q: How do push notifications work?
**A:** 
1. You publish a post on WordPress
2. A backend script sends notification via Firebase
3. All app users receive the notification
4. Tapping opens the specific post

### Q: Do I need a server for notifications?
**A:** You need either:
- A WordPress plugin that sends FCM notifications
- A custom PHP script in WordPress
- A cloud function (Firebase/AWS)

See `FIREBASE_SETUP.md` for implementation options.

### Q: Can users disable notifications?
**A:** Yes, there's a toggle in Settings screen.

## AdMob & Monetization

### Q: How much can I earn from ads?
**A:** It varies greatly based on:
- Number of active users
- User location (Western countries pay more)
- Ad placement and frequency
- User engagement time

Typical range: $0.50 - $5 per 1000 impressions (CPM).

### Q: When should I replace test ad IDs?
**A:** Replace test IDs with real AdMob IDs only when:
- App is ready for production
- You've created real ad units in AdMob
- You're about to publish to Play Store

**Never use real ad IDs during testing** - clicking your own ads can get you banned.

### Q: Can I control ad frequency?
**A:** Yes! Edit `app_config.dart`:
```dart
static const int showInterstitialAfterPosts = 5; // Show after every 5 posts
static const bool showBannerOnHome = true; // Enable/disable banner on home
```

### Q: Do ads work offline?
**A:** No, ads require internet connection.

## Customization

### Q: Can I change the app colors?
**A:** Yes! Edit `lib/config/app_config.dart` and change the color values. See `CUSTOMIZATION.md`.

### Q: Can I add more categories to bottom navigation?
**A:** Yes! Edit `lib/presentation/screens/main_screen.dart` and add more `BottomNavigationBarItem` entries.

### Q: Can I use a different font?
**A:** Yes! The app uses Google Fonts. Change in `lib/config/theme.dart`. Any font from [fonts.google.com](https://fonts.google.com) works.

### Q: How do I change the app icon?
**A:** Use Android Studio's Image Asset tool or an online generator like [appicon.co](https://appicon.co). See `CUSTOMIZATION.md`.

### Q: Can I remove features I don't need?
**A:** Yes! Set feature flags to `false` in `app_config.dart`:
```dart
static const bool enableBookmarks = false;
static const bool enableShare = false;
```

## WordPress Configuration

### Q: Which WordPress version is required?
**A:** WordPress 4.7 or higher (REST API included).

### Q: Do I need special WordPress plugins?
**A:** No plugins required for basic functionality. Optional plugins:
- Firebase Push Notification (for auto-notifications)
- Better REST API Featured Images (better image support)

### Q: How do I find WordPress category IDs?
**A:** 
1. Go to WordPress admin → Posts → Categories
2. Hover over a category name
3. Look at URL: `...tag_ID=123` (123 is the ID)

Or use the API: `your-site.com/wp-json/wp/v2/categories`

### Q: Can I use custom post types?
**A:** Yes, but you'll need to modify `wordpress_api.dart` to use your custom endpoint.

## Development & Building

### Q: I'm getting build errors. What should I do?
**A:**
```bash
flutter clean
flutter pub get
flutter build apk
```

If still failing, check:
- Flutter SDK is updated (`flutter upgrade`)
- All dependencies are compatible
- `google-services.json` is in `android/app/`

### Q: How do I test on a real device?
**A:**
1. Enable USB debugging on Android device
2. Connect via USB
3. Run `flutter devices` to verify
4. Run `flutter run`

### Q: How long does building take?
**A:** 
- First build: 5-10 minutes
- Subsequent builds: 1-3 minutes
- Release build: 5-15 minutes

### Q: What's the APK size?
**A:** Approximately 20-30 MB for release build (can be optimized further).

## Firebase Setup

### Q: Is Firebase free?
**A:** Yes, Firebase Spark (free) plan includes:
- Unlimited messaging
- 10GB storage
- 100 simultaneous connections

More than enough for most apps.

### Q: Do I need a credit card for Firebase?
**A:** No, not for the free Spark plan.

### Q: Where do I get the google-services.json file?
**A:** 
1. Firebase Console → Project Settings
2. Your apps → Android app
3. Download `google-services.json`
4. Place in `android/app/`

## Play Store Deployment

### Q: How much does Play Store cost?
**A:** One-time registration fee of $25 (as of 2024).

### Q: How long does review take?
**A:** Typically 1-3 days for first submission, faster for updates.

### Q: What do I need for Play Store submission?
**A:**
- App Bundle (`.aab` file)
- App icon (512x512 PNG)
- Feature graphic (1024x500 PNG)
- At least 2 screenshots
- Privacy policy URL
- App description

See `INSTALLATION.md` for complete checklist.

### Q: Can I publish without AdMob initially?
**A:** Yes! Set `enableAdMob = false` in config. Add ads later via app update.

## Troubleshooting

### Q: Posts not showing - app shows error
**A:** Check:
1. Website URL is correct in `app_config.dart`
2. WordPress REST API is enabled
3. Test in browser: `your-site.com/wp-json/wp/v2/posts`
4. No authentication required for public posts
5. Internet connection is working

### Q: Images not loading
**A:** Check:
1. Images exist in WordPress posts
2. Image URLs are accessible
3. Internet connection is working
4. Clear app cache and retry

### Q: App crashes on launch
**A:** Check:
1. `google-services.json` is present
2. Package name matches Firebase configuration
3. All dependencies installed (`flutter pub get`)
4. Check logs: `flutter logs`

### Q: Notifications not received
**A:** Check:
1. Firebase is configured correctly
2. `google-services.json` in place
3. Notifications enabled in app settings
4. Notifications enabled in device settings
5. Test with Firebase Console test message

### Q: Ads not showing
**A:**
1. Using test ad IDs? They should work immediately
2. Using real ad IDs? Wait 24-48 hours after creating ad units
3. Check AdMob dashboard for status
4. Verify internet connection
5. Check app logs for ad errors

### Q: Dark mode not working
**A:** Check:
1. Dark mode toggle is ON in Settings
2. Restart app after toggling
3. Check device system theme setting

## Performance

### Q: App is slow. How to optimize?
**A:**
1. Reduce `postsPerPage` in config
2. Compress images on WordPress
3. Enable caching (already enabled)
4. Use image optimization plugins on WordPress
5. Build in release mode (`--release`)

### Q: App size is too large. How to reduce?
**A:**
1. Remove unused dependencies from `pubspec.yaml`
2. Use `--split-per-abi` flag when building
3. Enable R8/ProGuard (already configured)
4. Remove unused assets

### Q: Cache taking too much space?
**A:** Users can clear cache in Settings → Clear Cache. Or reduce `cacheExpiryHours` in config.

## Support & Updates

### Q: How do I update the app after publishing?
**A:**
1. Make changes to code
2. Increment version in `pubspec.yaml`
3. Build new app bundle
4. Upload to Play Store
5. Users get automatic update notification

### Q: Can I add new features later?
**A:** Yes! This is the beauty of app updates. Common additions:
- New screens
- Social login
- Comments section
- User profiles
- In-app purchases

### Q: Where can I get help?
**A:**
- Review documentation files
- Check Flutter documentation: [flutter.dev](https://flutter.dev)
- Check WordPress REST API docs: [developer.wordpress.org/rest-api](https://developer.wordpress.org/rest-api/)
- Email: support@mazhinoukri.in

### Q: Can I hire someone to customize this?
**A:** Yes! Look for Flutter developers on:
- Upwork
- Fiverr
- Freelancer
- Local development agencies

### Q: Is the source code mine to keep?
**A:** Yes! This is your app. Modify, rebrand, and use as you wish.

## Advanced Questions

### Q: Can I add user authentication?
**A:** Yes, but requires custom implementation:
1. WordPress plugin for JWT authentication
2. Login screen in Flutter
3. API calls with auth token
4. User-specific features

### Q: Can users comment on posts?
**A:** Not in current version. You can add:
1. Comments API integration
2. Comment submission form
3. Comment display widget

### Q: Can I monetize without AdMob?
**A:** Yes, alternatives:
- Sponsored posts
- Affiliate marketing
- Premium subscription (with in-app purchase)
- Direct advertising deals

### Q: Can I make iOS version?
**A:** Yes! Flutter is cross-platform. You'll need:
- macOS computer
- Xcode
- Apple Developer account ($99/year)
- iOS-specific Firebase configuration

### Q: Can I add analytics?
**A:** Firebase Analytics is already integrated! View data in Firebase Console.

### Q: How do I track user behavior?
**A:** Use Firebase Analytics:
```dart
FirebaseAnalytics.instance.logEvent(
  name: 'post_viewed',
  parameters: {'post_id': postId},
);
```

## Still Have Questions?

Contact: support@mazhinoukri.in

Or check:
- `COMPLETE_GUIDE.md` - Overview
- `INSTALLATION.md` - Setup steps
- `CUSTOMIZATION.md` - How to customize
- `FIREBASE_SETUP.md` - Firebase config
- `ADMOB_SETUP.md` - AdMob config
