import 'dart:io';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../config/app_config.dart';

class AdMobService {
  static BannerAd? _bannerAd;
  static InterstitialAd? _interstitialAd;
  static AppOpenAd? _appOpenAd;
  static int _postViewCount = 0;
  static bool _isShowingAd = false;

  // Initialize AdMob
  static Future<void> initialize() async {
    if (!AppConfig.enableAdMob) return;

    await MobileAds.instance.initialize();

    // Load app open ad
    loadAppOpenAd();
  }

  // Banner Ad
  static void loadBannerAd({
    required Function(BannerAd) onAdLoaded,
    Function()? onAdFailedToLoad,
  }) {
    if (!AppConfig.enableAdMob) return;

    _bannerAd = BannerAd(
      adUnitId: _getBannerAdUnitId(),
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          onAdLoaded(ad as BannerAd);
        },
        onAdFailedToLoad: (ad, error) {
          print('Banner ad failed to load: $error');
          ad.dispose();
          if (onAdFailedToLoad != null) {
            onAdFailedToLoad();
          }
        },
      ),
    );

    _bannerAd!.load();
  }

  static void disposeBannerAd() {
    _bannerAd?.dispose();
    _bannerAd = null;
  }

  // Interstitial Ad
  static void loadInterstitialAd() {
    if (!AppConfig.enableAdMob) return;

    InterstitialAd.load(
      adUnitId: _getInterstitialAdUnitId(),
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              loadInterstitialAd(); // Load next ad
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              print('Interstitial ad failed to show: $error');
              ad.dispose();
              loadInterstitialAd();
            },
          );
        },
        onAdFailedToLoad: (error) {
          print('Interstitial ad failed to load: $error');
          _interstitialAd = null;
        },
      ),
    );
  }

  static void showInterstitialAd() {
    if (!AppConfig.enableAdMob || _interstitialAd == null) return;

    _postViewCount++;

    if (_postViewCount >= AppConfig.showInterstitialAfterPosts) {
      _interstitialAd!.show();
      _postViewCount = 0;
    }
  }

  // App Open Ad
  static void loadAppOpenAd() {
    if (!AppConfig.enableAdMob) return;

    AppOpenAd.load(
      adUnitId: _getAppOpenAdUnitId(),
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          _appOpenAd = ad;
          _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              loadAppOpenAd(); // Load next ad
              _isShowingAd = false;
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              print('App open ad failed to show: $error');
              ad.dispose();
              loadAppOpenAd();
              _isShowingAd = false;
            },
            onAdShowedFullScreenContent: (ad) {
              _isShowingAd = true;
            },
          );
        },
        onAdFailedToLoad: (error) {
          print('App open ad failed to load: $error');
          _appOpenAd = null;
        },
      ),
      orientation: AppOpenAd.orientationPortrait,
    );
  }

  static void showAppOpenAd() {
    if (!AppConfig.enableAdMob || _appOpenAd == null || _isShowingAd) return;
    _appOpenAd!.show();
  }

  // Native Ad
  static NativeAd createNativeAd({
    required Function(NativeAd) onAdLoaded,
    Function()? onAdFailedToLoad,
  }) {
    return NativeAd(
      adUnitId: _getNativeAdUnitId(),
      factoryId: 'listTile', // This should match your native ad factory
      request: const AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          onAdLoaded(ad as NativeAd);
        },
        onAdFailedToLoad: (ad, error) {
          print('Native ad failed to load: $error');
          ad.dispose();
          if (onAdFailedToLoad != null) {
            onAdFailedToLoad();
          }
        },
      ),
    );
  }

  // Get platform-specific ad unit IDs
  static String _getBannerAdUnitId() {
    if (Platform.isAndroid) {
      return AppConfig.androidBannerAdId;
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String _getInterstitialAdUnitId() {
    if (Platform.isAndroid) {
      return AppConfig.androidInterstitialAdId;
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String _getNativeAdUnitId() {
    if (Platform.isAndroid) {
      return AppConfig.androidNativeAdId;
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  static String _getAppOpenAdUnitId() {
    if (Platform.isAndroid) {
      return AppConfig.androidAppOpenAdId;
    } else {
      throw UnsupportedError('Unsupported platform');
    }
  }

  // Dispose all ads
  static void disposeAll() {
    _bannerAd?.dispose();
    _interstitialAd?.dispose();
    _appOpenAd?.dispose();
  }
}
