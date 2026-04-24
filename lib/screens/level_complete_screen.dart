import 'package:flutter/material.dart';

import '../ds/app_colors.dart';
import '../l10n/app_localizations.dart';
import '../widgets/primary_button.dart';
import '../widgets/score_display.dart';
import '../widgets/sprite_widget.dart';
import 'gameplay_screen.dart';
import 'home_screen.dart';

class LevelCompleteScreen extends StatelessWidget {
  const LevelCompleteScreen({super.key, required this.score, required this.phase});

  final int score;
  final int phase;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SpriteWidget(assetPath: 'assets/sprites/medalGold.png', width: 80),
            const SizedBox(height: 16),
            Text(
              l10n.labelLevelComplete,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.labelScore, style: const TextStyle(color: AppColors.secondary)),
                const SizedBox(width: 8),
                ScoreDisplay(score: score),
              ],
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: l10n.buttonContinue,
              onPressed: () => Navigator.pushReplacement<void, void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => GameplayScreen(phase: phase + 1),
                ),
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: l10n.buttonHome,
              small: true,
              onPressed: () => Navigator.pushAndRemoveUntil<void>(
                context,
                MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
                (_) => false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
