import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'ad_helper.dart';

class AdService {
  static BannerAd? bannerAd;
  static bool isBannerLoaded = false;

  static InterstitialAd? interstitialAd;
  static bool isInterstitialLoaded = false;

  // ---------------- LOAD BANNER ----------------
  static void loadBanner() {
    bannerAd = BannerAd(
      adUnitId: AdHelper.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          isBannerLoaded = true;
        },
        onAdFailedToLoad: (ad, error) {
          isBannerLoaded = false;
          ad.dispose();
        },
      ),
    );

    bannerAd!.load();
  }

  // ---------------- LOAD INTERSTITIAL ----------------
  static void loadInterstitial() {
    InterstitialAd.load(
      adUnitId: AdHelper.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          interstitialAd = ad;
          isInterstitialLoaded = true;

          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              isInterstitialLoaded = false;
              loadInterstitial(); // load again after closing
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              isInterstitialLoaded = false;
              loadInterstitial();
            },
          );
        },
        onAdFailedToLoad: (error) {
          isInterstitialLoaded = false;
        },
      ),
    );
  }

  // ---------------- SHOW INTERSTITIAL ----------------
  static void showInterstitial() {
    if (isInterstitialLoaded && interstitialAd != null) {
      interstitialAd!.show();
      interstitialAd = null;
      isInterstitialLoaded = false;
    }
  }

  // ---------------- DISPOSE ----------------
  static void disposeAds() {
    bannerAd?.dispose();
    interstitialAd?.dispose();
  }
}
