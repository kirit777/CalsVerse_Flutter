import 'package:flutter/foundation.dart';

class AdHelper {
  // ---------------- BANNER ----------------
  static String get bannerAdUnitId {
    if (kDebugMode) {
      // TEST Banner ID
      return "ca-app-pub-3940256099942544/6300978111";
    } else {
      // REAL Banner ID
       return "ca-app-pub-3940256099942544/6300978111";
      //return "ca-app-pub-4385396464125945/7192030939";
    }
  }

  // ---------------- INTERSTITIAL ----------------
  static String get interstitialAdUnitId {
    if (kDebugMode) {
      // TEST Interstitial ID
      return "ca-app-pub-3940256099942544/1033173712";
    } else {
      // REAL Interstitial ID
       return "ca-app-pub-3940256099942544/1033173712";
      //return "ca-app-pub-4385396464125945/1962930570";
    }
  }
}
