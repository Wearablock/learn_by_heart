import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../services/ad_service.dart' show FlashcardAdsManager;
import '../services/iap_service.dart' show PremiumManager;

/// A widget that displays a banner ad for flashcard app
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    PremiumManager.shared.statusNotifier.addListener(_onPremiumChanged);
    _loadAd();
  }

  /// Drop the banner as soon as the ad removal purchase is granted or restored
  void _onPremiumChanged() {
    if (FlashcardAdsManager.canShowAds || _bannerAd == null) return;
    _bannerAd?.dispose();
    setState(() {
      _bannerAd = null;
      _isLoaded = false;
    });
  }

  Future<void> _loadAd() async {
    if (!FlashcardAdsManager.canShowAds) return;
    await FlashcardAdsManager.shared.ready;
    if (!mounted || !FlashcardAdsManager.canShowAds) return;

    _bannerAd = FlashcardAdsManager.shared.buildBanner(
      onLoaded: (ad) {
        if (!mounted) return;
        setState(() {
          _isLoaded = true;
        });
        _onPremiumChanged();
      },
      onError: (ad, error) {
        ad.dispose();
        if (kDebugMode) debugPrint('Banner ad failed to load: ${error.message}');
      },
    );
    _bannerAd?.load();
  }

  @override
  void dispose() {
    PremiumManager.shared.statusNotifier.removeListener(_onPremiumChanged);
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!FlashcardAdsManager.canShowAds) return const SizedBox.shrink();
    if (!_isLoaded || _bannerAd == null) {
      return const SizedBox(height: 50);
    }

    return SizedBox(
      width: _bannerAd!.size.width.toDouble(),
      height: _bannerAd!.size.height.toDouble(),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}

/// A container that places content above a banner ad
class BannerAdContainer extends StatelessWidget {
  final Widget child;

  const BannerAdContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: child),
        const SafeArea(
          top: false,
          child: BannerAdWidget(),
        ),
      ],
    );
  }
}
