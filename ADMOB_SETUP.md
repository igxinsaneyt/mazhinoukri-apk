# AdMob Setup Guide

## Step 1: Create AdMob Account

1. Go to [AdMob](https://admob.google.com)
2. Sign in with Google account
3. Create a new AdMob account

## Step 2: Create an App

1. Click "Apps" in left menu
2. Click "Add App"
3. Select "Android"
4. Enter app name: `Mazhinoukri Jobs`
5. Note your **App ID**

## Step 3: Create Ad Units

Create the following ad units:

### Banner Ad
- Click "Ad units" > "Add ad unit"
- Select "Banner"
- Name: `Home Banner`
- Note the **Ad Unit ID**

### Interstitial Ad
- Click "Ad units" > "Add ad unit"
- Select "Interstitial"
- Name: `Post Interstitial`
- Note the **Ad Unit ID**

### Native Ad
- Click "Ad units" > "Add ad unit"
- Select "Native"
- Name: `List Native`
- Note the **Ad Unit ID**

### App Open Ad
- Click "Ad units" > "Add ad unit"
- Select "App open"
- Name: `App Launch`
- Note the **Ad Unit ID**

## Step 4: Update App Config

Edit `lib/config/app_config.dart` and replace test IDs with your actual IDs:

```dart
// ========== ADMOB IDS ==========
static const String androidAdMobAppId = 'ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX';

// Banner Ad IDs
static const String androidBannerAdId = 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX';

// Interstitial Ad IDs
static const String androidInterstitialAdId = 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX';

// Native Ad IDs
static const String androidNativeAdId = 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX';

// App Open Ad IDs
static const String androidAppOpenAdId = 'ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX';
```

## Step 5: Update AndroidManifest.xml

Replace the test App ID in `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX"/>
```

## Step 6: Enable AdMob Features

In `lib/config/app_config.dart`, ensure ads are enabled:

```dart
static const bool enableAdMob = true;
static const bool showBannerOnHome = true;
static const bool showBannerOnArticle = true;
static const bool showNativeAdsInList = true;
```

## Step 7: Test Ads

### Using Test Ads
The app comes with test ad IDs configured. Keep them during development.

### Using Real Ads
⚠️ **Important**: Only use real ad IDs in production. Using real ads during testing can get your AdMob account banned.

## Ad Placement Strategy

The app shows ads in these locations:

1. **Banner Ads**
   - Home screen (top/bottom)
   - Article detail screen (bottom)

2. **Interstitial Ads**
   - After viewing 5 posts
   - Configurable in `app_config.dart`

3. **Native Ads**
   - In post lists (every 4 posts)
   - Blends with content

4. **App Open Ads**
   - When app launches
   - When returning from background

## Ad Settings

Customize ad behavior in `lib/config/app_config.dart`:

```dart
// Show interstitial after every 5 posts viewed
static const int showInterstitialAfterPosts = 5;

// Show native ad after every 4 posts
static const int nativeAdPosition = 4;
```

## Revenue Optimization Tips

1. Enable all ad formats
2. Place ads naturally in content flow
3. Don't overload users with too many ads
4. Monitor AdMob analytics regularly
5. Test different ad placements

## Troubleshooting

### Ads Not Showing
- Check internet connection
- Verify ad unit IDs are correct
- Check AdMob dashboard for status
- Wait 24-48 hours for new apps to start serving ads

### Test Ads Not Showing
- Ensure you're using test ad IDs during development
- Check device has internet connection
- Check logs for error messages

## Production Checklist

- [ ] Replace all test ad IDs with real ad IDs
- [ ] Update App ID in AndroidManifest.xml
- [ ] Test all ad placements
- [ ] Monitor AdMob dashboard
- [ ] Enable ads in app config
- [ ] Build release APK

## Important Notes

⚠️ **Never click your own ads** - This violates AdMob policy
⚠️ **Use test ads during development** - Prevents invalid traffic
⚠️ **Follow AdMob policies** - Review policy before publishing
