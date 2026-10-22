import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import '../../../../core/services/ad_service.dart' show FlashcardAdsManager;
import '../../../../core/services/iap_service.dart' show PremiumManager;
import '../../../../l10n/app_localizations.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../dashboard/presentation/providers/dashboard_provider.dart';
import '../../../cards/presentation/pages/cards_page.dart';
import '../../../statistics/presentation/pages/statistics_page.dart';
import '../../../statistics/presentation/providers/statistics_provider.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../providers/navigation_provider.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _previousIndex = 0;
  BannerAd? _bannerAd;
  bool _isBannerAdLoaded = false;

  @override
  void initState() {
    super.initState();
    PremiumManager.shared.statusNotifier.addListener(_onPremiumChanged);
    _loadBannerAd();
  }

  @override
  void dispose() {
    PremiumManager.shared.statusNotifier.removeListener(_onPremiumChanged);
    _bannerAd?.dispose();
    super.dispose();
  }

  /// Drop the banner as soon as the ad removal purchase is granted or restored
  void _onPremiumChanged() {
    if (FlashcardAdsManager.canShowAds || _bannerAd == null) return;
    _bannerAd?.dispose();
    setState(() {
      _bannerAd = null;
      _isBannerAdLoaded = false;
    });
  }

  void _loadBannerAd() {
    if (!FlashcardAdsManager.canShowAds) return;

    _bannerAd = FlashcardAdsManager.shared.buildBanner(
      onLoaded: (ad) {
        if (!mounted) return;
        setState(() {
          _isBannerAdLoaded = true;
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

  void _onDestinationSelected(BuildContext context, int index) {
    final navProvider = context.read<NavigationProvider>();

    // Refresh data when switching to dashboard or statistics tab
    if (index == 0 && _previousIndex != 0) {
      context.read<DashboardProvider>().refresh();
    } else if (index == 2 && _previousIndex != 2) {
      context.read<StatisticsProvider>().refresh();
    }

    _previousIndex = index;
    navProvider.setIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer<NavigationProvider>(
      builder: (context, navProvider, child) {
        return Scaffold(
          body: IndexedStack(
            index: navProvider.currentIndex,
            children: const [
              DashboardPage(),
              CardsPage(),
              StatisticsPage(),
              SettingsPage(),
            ],
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Banner Ad
              if (_isBannerAdLoaded && _bannerAd != null && FlashcardAdsManager.canShowAds)
                SafeArea(
                  top: false,
                  bottom: false,
                  child: SizedBox(
                    width: _bannerAd!.size.width.toDouble(),
                    height: _bannerAd!.size.height.toDouble(),
                    child: AdWidget(ad: _bannerAd!),
                  ),
                ),
              // Navigation Bar
              NavigationBar(
                selectedIndex: navProvider.currentIndex,
                onDestinationSelected: (index) => _onDestinationSelected(context, index),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.home_outlined),
                    selectedIcon: const Icon(Icons.home),
                    label: l10n.navHome,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.library_books_outlined),
                    selectedIcon: const Icon(Icons.library_books),
                    label: l10n.navCards,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.bar_chart_outlined),
                    selectedIcon: const Icon(Icons.bar_chart),
                    label: l10n.navStatistics,
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.settings_outlined),
                    selectedIcon: const Icon(Icons.settings),
                    label: l10n.navSettings,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
