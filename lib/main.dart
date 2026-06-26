import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive/hive.dart';
import 'package:provider/provider.dart';
import 'config/theme.dart';
import 'data/providers/post_provider.dart';
import 'data/providers/category_provider.dart';
import 'data/providers/theme_provider.dart';
import 'data/services/cache_service.dart';
import 'data/services/notification_service.dart';
import 'data/services/admob_service.dart';
import 'presentation/screens/main_screen.dart';
import 'presentation/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint('--- APP STARTUP SEQUENCE ---');

  // Initialize Firebase
  try {
    debugPrint('Initializing Firebase...');
    await Firebase.initializeApp().timeout(const Duration(seconds: 10));
    debugPrint('Firebase initialized.');
  } catch (e) {
    debugPrint('Firebase init failed: $e');
  }

  Object? initError;
  try {
    debugPrint('Initializing Hive via custom MethodChannel...');
    const platform = MethodChannel('com.mazhinoukri.jobs/path');
    final String dbPath = await platform.invokeMethod('getAppDir');
    Hive.init(dbPath);
    debugPrint('Hive.init done. Initializing CacheService...');
    await CacheService.init(); // removed timeout to prevent partial init issues
    debugPrint('CacheService initialized.');
  } catch (e) {
    debugPrint('Hive/Cache init failed: $e');
    initError = e;
  }

  // Initialize Notifications
  try {
    debugPrint('Initializing Notifications...');
    await NotificationService.initialize().timeout(const Duration(seconds: 5));
    debugPrint('Notifications initialized.');
  } catch (e) {
    debugPrint('Notification init failed: $e');
  }

  // Initialize AdMob (non-blocking)
  try {
    debugPrint('Initializing AdMob...');
    AdMobService.initialize().timeout(const Duration(seconds: 5)).catchError((e) {
      debugPrint('AdMob init failed: $e');
    });
  } catch (e) {
    debugPrint('AdMob error: $e');
  }

  try {
    debugPrint('Loading AdMob Interstitial...');
    AdMobService.loadInterstitialAd();
  } catch (e) {
    debugPrint('AdMob Interstitial error: $e');
  }

  debugPrint('--- STARTING RUNAPP ---');
  if (initError != null) {
    runApp(MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text(
            'Initialization Failed:\n$initError',
            style: const TextStyle(color: Colors.red, fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    ));
  } else {
    runApp(const MyApp());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ErrorWidget.builder = (FlutterErrorDetails details) {
      return Directionality(
        textDirection: TextDirection.ltr,
        child: Material(
          child: Container(
            color: Colors.red.shade900,
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Crash Caught!',
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    details.exceptionAsString(),
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    details.stack.toString(),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    };

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => PostProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Mazhinoukri Jobs',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            home: const SplashScreen(),
            routes: {
              '/main': (context) => const MainScreen(),
            },
          );
        },
      ),
    );
  }
}
