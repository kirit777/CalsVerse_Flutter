import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../core/constants/tool_list.dart';
import '../../core/storage/app_storage.dart';
import '../../core/theme/app_colors.dart';
import '../../core/ads/ad_service.dart';

import '../settings/settings_screen.dart';
import '../tool_selector/tool_selector_screen.dart';
import '../tools/tool_renderer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ToolType currentTool = ToolType.basicCalculator;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitialTool();

    // 🔥 LOAD ADS
    AdService.loadBanner();
    AdService.loadInterstitial();
  }

  @override
  void dispose() {
    AdService.disposeAds();
    super.dispose();
  }

  Future<void> _loadInitialTool() async {
    final lastTool = await AppStorage.getLastSelectedTool();
    final defaultTool = await AppStorage.getDefaultTool();

    setState(() {
      currentTool = lastTool ?? defaultTool;
      isLoading = false;
    });
  }

  String get toolTitle {
    return ToolList.allTools.firstWhere((e) => e.type == currentTool).title;
  }

  Future<void> _openToolSelector() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ToolSelectorScreen(selectedTool: currentTool),
      ),
    );


    if (result != null && result is ToolType) {
      setState(() => currentTool = result);
      await AppStorage.setLastSelectedTool(result);

      // 🔥 SHOW FULL SCREEN AD WHEN TOOL CHANGES
      AdService.showInterstitial();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF374151),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    // TOP NAV BAR
                    Row(
                      children: [
                        GestureDetector(
                          onTap: _openToolSelector,
                          child: Container(
                            height: 46,
                            width: 46,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(23),
                              color: const Color(0xFF7C8A9F),
                            ),
                            child: const Icon(
                              Icons.grid_view_rounded,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                toolTitle,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                "Tap menu to change tool",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontSize: 12,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            AdService.showInterstitial();

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SettingsScreen(),
                              ),
                            );
                          },
                          child: Container(
                            height: 46,
                            width: 46,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(23),
                              color: const Color(0xFF7C8A9F),
                            ),
                            child: const Icon(
                              Icons.settings_rounded,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    )
                        .animate()
                        .fadeIn(duration: 300.ms)
                        .slideY(begin: -0.2),

                    const SizedBox(height: 18),

                    // MAIN TOOL AREA
                    Expanded(
                      child: isLoading
                          ? Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                                backgroundColor:
                                    Colors.white.withOpacity(0.15),
                              ),
                            )
                          : AnimatedOpacity(
                              opacity: 1,
                              duration:
                                  const Duration(milliseconds: 200),
                              child: SizedBox(
                                width: double.infinity,
                                height: double.infinity,
                                child:
                                    ToolRenderer(tool: currentTool),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),

            // 🔥 BANNER AD AT BOTTOM
            if (AdService.isBannerLoaded &&
                AdService.bannerAd != null)
              Container(
                alignment: Alignment.center,
                color: const Color(0xFF374151),
                width: AdService.bannerAd!.size.width.toDouble(),
                height: AdService.bannerAd!.size.height.toDouble(),
                child: AdWidget(ad: AdService.bannerAd!),
              ),
          ],
        ),
      ),
    );
  }
}
