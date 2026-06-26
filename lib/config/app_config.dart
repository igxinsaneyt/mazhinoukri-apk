import 'package:flutter/material.dart';

class AppConfig {
  // ========== WEBSITE CONFIGURATION ==========
  static const String websiteUrl = 'https://mazhinoukri.in';
  static const String apiBaseUrl = '$websiteUrl/wp-json/wp/v2';
  static const String appName = 'Mazhinoukri Jobs';
  static const String appTagline = 'Your Gateway to Government Jobs';

  // ========== API ENDPOINTS ==========
  static const String postsEndpoint = '$apiBaseUrl/posts';
  static const String categoriesEndpoint = '$apiBaseUrl/categories';
  static const String tagsEndpoint = '$apiBaseUrl/tags';
  static const String mediaEndpoint = '$apiBaseUrl/media';
  static const String searchEndpoint = '$apiBaseUrl/posts';

  // ========== APP SETTINGS ==========
  static const int postsPerPage = 10;
  static const int cacheExpiryHours = 24;
  static const bool enableAnalytics = true;
  static const bool enableCrashReporting = true;

  // ========== ADMOB IDs ==========
  // Replace with your actual AdMob IDs
  static const String androidAdMobAppId = 'ca-app-pub-3940256099942544~3347511713'; // Test ID

  // Banner Ad IDs
  static const String androidBannerAdId = 'ca-app-pub-3940256099942544/6300978111'; // Test ID

  // Interstitial Ad IDs
  static const String androidInterstitialAdId = 'ca-app-pub-3940256099942544/1033173712'; // Test ID

  // Native Ad IDs
  static const String androidNativeAdId = 'ca-app-pub-3940256099942544/2247696110'; // Test ID

  // App Open Ad IDs
  static const String androidAppOpenAdId = 'ca-app-pub-3940256099942544/9257395921'; // Test ID

  // ========== FIREBASE ==========
  static const String fcmServerKey = 'YOUR_FCM_SERVER_KEY';

  // ========== COLORS ==========
  static const Color primaryColor = Color(0xFF1A237E); // Deep Blue
  static const Color accentColor = Color(0xFFFF6F00); // Orange
  static const Color secondaryColor = Color(0xFFFFC107); // Yellow
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color cardColor = Colors.white;
  static const Color textPrimaryColor = Color(0xFF212121);
  static const Color textSecondaryColor = Color(0xFF757575);

  // Dark Mode Colors
  static const Color darkBackgroundColor = Color(0xFF121212);
  static const Color darkCardColor = Color(0xFF1E1E1E);
  static const Color darkTextPrimaryColor = Color(0xFFFFFFFF);
  static const Color darkTextSecondaryColor = Color(0xFFB0B0B0);

  // ========== SOCIAL & CONTACT ==========
  static const String privacyPolicyUrl = '$websiteUrl/privacy-policy';
  static const String termsUrl = '$websiteUrl/terms-and-conditions';
  static const String contactEmail = 'support@mazhinoukri.in';
  static const String websiteDisplayUrl = 'www.mazhinoukri.in';

  // ========== CATEGORY IDS (Update after fetching from WordPress) ==========
  // You can fetch these dynamically or hardcode after checking your WordPress
  static const Map<String, int> categoryIds = {
    'latest_jobs': 0, // Will be fetched dynamically
    'admit_card': 0,
    'results': 0,
    'answer_key': 0,
  };

  // ========== FEATURE FLAGS ==========
  static const bool enableNotifications = true;
  static const bool enableAdMob = true;
  static const bool enableOfflineMode = true;
  static const bool enableBookmarks = true;
  static const bool enableShare = true;

  // ========== AD SETTINGS ==========
  static const int showInterstitialAfterPosts = 5; // Show interstitial after every 5 posts viewed
  static const bool showBannerOnHome = true;
  static const bool showBannerOnArticle = true;
  static const bool showNativeAdsInList = true;
  static const int nativeAdPosition = 4; // Show native ad after every 4 posts

  // ========== UI SETTINGS ==========
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double padding = 16.0;
  static const double smallPadding = 8.0;

  // ========== NOTIFICATION SETTINGS ==========
  static const String notificationChannelId = 'mazhinoukri_jobs_channel';
  static const String notificationChannelName = 'Job Updates';
  static const String notificationChannelDescription = 'Notifications for new job postings';
}
