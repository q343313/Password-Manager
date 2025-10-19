import 'package:flutter/cupertino.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdsProvider extends ChangeNotifier {
  bool isbanneradloaded = false;
  bool isinterialads = false;
  bool isrewaredloaded = false;
  InterstitialAd?interstitialAd;
  BannerAd? bannerAd;
  RewardedAd?rewardedAd;

  Future<void> initializeBannerAd() async {
    bannerAd = BannerAd(
      size: AdSize.banner,
      adUnitId: "ca-app-pub-3940256099942544/6300978111", // ✅ Test Ad ID
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          isbanneradloaded = true;
          notifyListeners(); // ✅ UI update
        },
        onAdFailedToLoad: (ad, error) {
          isbanneradloaded = false;
          ad.dispose();
          notifyListeners(); // ✅ UI update
          print("Banner failed to load: ${error.message}");
        },
        onAdClosed: (ad) {
          isbanneradloaded = false;
          ad.dispose();
          notifyListeners(); // ✅ UI update
        },
      ),
      request: const AdRequest(),
    );

    await bannerAd!.load();
  }

  @override
  void dispose() {
    bannerAd?.dispose();
    super.dispose();
  }


  void initializeInterialid() async {
    await InterstitialAd.load(
      adUnitId: "ca-app-pub-3940256099942544/1033173712", // test id
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ads) {
          isinterialads = true;
          interstitialAd = ads;

          // zaruri: jab close ho jaye to naya ad load karna
          interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              isinterialads = false;
              notifyListeners();
              initializeInterialid(); // 🔄 naya ad load karo
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              isinterialads = false;
              notifyListeners();
              initializeInterialid(); // 🔄 naya ad load karo
            },
          );

          notifyListeners();
        },
        onAdFailedToLoad: (error) {
          isinterialads = false;
          interstitialAd = null;
          notifyListeners();
          print("Interstitial failed: ${error.message}");
        },
      ),
    );
  }


  void initialirzedrewaredd() async {
    await RewardedAd.load(
      adUnitId: "ca-app-pub-3940256099942544/5224354917", // test id
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ads) {
          isrewaredloaded = true;
          rewardedAd = ads;

          // zaruri: jab close ho jaye to naya ad load karna
          rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              isrewaredloaded = false;
              notifyListeners();
              initialirzedrewaredd(); // 🔄 naya ad load karo
            },
            onAdFailedToShowFullScreenContent: (ad, error) {
              ad.dispose();
              isrewaredloaded = false;
              notifyListeners();
              initialirzedrewaredd(); // 🔄 naya ad load karo
            },
          );

          notifyListeners();
        },
        onAdFailedToLoad: (error) {
          isrewaredloaded = false;
          rewardedAd = null;
          notifyListeners();
          print("Rewarded failed: ${error.message}");
        },
      ),
    );
  }

}
