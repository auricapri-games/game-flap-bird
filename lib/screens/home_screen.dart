import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ds/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../widgets/primary_button.dart';
import '../widgets/score_display.dart';
import '../widgets/sprite_widget.dart';
import 'legal_screen.dart';
import 'level_select_screen.dart';
import 'remove_ads_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _bestScore = 0;

  @override
  void initState() {
    super.initState();
    _loadBestScore();
  }

  Future<void> _loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() => _bestScore = prefs.getInt('best_score') ?? 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            const SpriteWidget(assetPath: 'assets/sprites/planeBlue1.png', width: 100),
            const SizedBox(height: 12),
            Text(
              l10n.appTitle,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.labelBestScore, style: const TextStyle(color: AppColors.secondary)),
                const SizedBox(width: 8),
                ScoreDisplay(score: _bestScore, fontSize: 20),
              ],
            ),
            const Spacer(),
            PrimaryButton(
              label: l10n.buttonPlay,
              onPressed: () => Navigator.push<void>(
                context,
                MaterialPageRoute<void>(builder: (_) => const LevelSelectScreen()),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PrimaryButton(
                  label: l10n.buttonSettings,
                  small: true,
                  onPressed: () => Navigator.push<void>(
                    context,
                    MaterialPageRoute<void>(builder: (_) => const SettingsScreen()),
                  ),
                ),
                const SizedBox(width: 16),
                PrimaryButton(
                  label: l10n.buttonRemoveAds,
                  small: true,
                  onPressed: () => Navigator.push<void>(
                    context,
                    MaterialPageRoute<void>(builder: (_) => const RemoveAdsScreen()),
                  ),
                ),
                const SizedBox(width: 16),
                PrimaryButton(
                  label: l10n.buttonLegal,
                  small: true,
                  onPressed: () => Navigator.push<void>(
                    context,
                    MaterialPageRoute<void>(builder: (_) => const LegalScreen()),
                  ),
                ),
              ],
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
